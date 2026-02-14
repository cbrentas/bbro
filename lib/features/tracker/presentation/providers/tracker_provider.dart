
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/grade_count.dart';
import '../../data/models/session.dart';
import '../../data/session_repository.dart';
import 'rest_timer_provider.dart';
import 'timer_provider.dart';

class TrackerNotifier extends Notifier<List<GradeCount>> {
  final SessionRepository _repository = SessionRepository();
  Session? _currentSession;

  @override
  List<GradeCount> build() {
    // Default state
    return [
      GradeCount(id: const Uuid().v4(), label: '3'),
      GradeCount(id: const Uuid().v4(), label: '4'),
      GradeCount(id: const Uuid().v4(), label: '5'),
    ];
  }

  // --- Session Management ---

  Future<void> startNewSession(int durationMinutes) async {
    final startTime = DateTime.now();
    _currentSession = Session(
      id: const Uuid().v4(),
      startTime: startTime,
      durationMinutes: durationMinutes,
      grades: state,
    );
    await _repository.saveSession(_currentSession!);
    ref.read(activeSessionStatusProvider.notifier).set(_currentSession);
    
    // Initialize Timer (but don't start yet, wait for manual start)
    ref.read(timerProvider.notifier).initializeFromSession(startTime, durationMinutes);
  }

  Future<void> loadSession(Session session) async {
    print('DEBUG: Loading session ${session.id}');
    _currentSession = session;
    state = session.grades;
    // Only set active if it's not finished
    if (session.completedTime == null) {
       ref.read(activeSessionStatusProvider.notifier).set(_currentSession);
    } else {
       ref.read(activeSessionStatusProvider.notifier).set(null);
    }
    
    // Initialize Timer with restored state
    ref.read(timerProvider.notifier).initializeFromSession(
      session.startTime, 
      session.durationMinutes,
      targetEndTime: session.timerTargetEndTime,
      remainingSeconds: session.timerRemainingSeconds,
    );
  }
  
  Future<void> deleteSession(String sessionId) async {
    // If we're deleting the active session...
    
    // Stop logs, clear state
    if (_currentSession?.id == sessionId) {
      ref.read(timerProvider.notifier).stop();
      ref.read(activeSessionStatusProvider.notifier).set(null);
      _currentSession = null;
      // Reset state? Maybe keep it or reset
    }
    
    await _repository.deleteSession(sessionId);
  }
  
  Future<void> updateSessionTitle(String sessionId, String newTitle) async {
    if (_currentSession?.id == sessionId) {
      _currentSession = _currentSession!.copyWith(title: newTitle);
      await _repository.saveSession(_currentSession!);
      ref.read(activeSessionStatusProvider.notifier).set(_currentSession);
    } else {
      // Load, update, save
      final sessions = await _repository.loadSessions();
      final index = sessions.indexWhere((s) => s.id == sessionId);
      if (index != -1) {
        final updated = sessions[index].copyWith(title: newTitle);
        await _repository.saveSession(updated);
      }
    }
  }

  Future<void> finishSession() async {
    if (_currentSession == null) return;
    
    _currentSession = Session(
      id: _currentSession!.id,
      startTime: _currentSession!.startTime,
      durationMinutes: _currentSession!.durationMinutes,
      completedTime: DateTime.now(), // Mark as done
      timerTargetEndTime: null, 
      timerRemainingSeconds: null,
      grades: state,
      logs: _currentSession!.logs,
    );
    await _repository.saveSession(_currentSession!);
    
    // Clear active state
    ref.read(activeSessionStatusProvider.notifier).set(null);
    
    // Stop timer
    ref.read(timerProvider.notifier).stop();
  }

  // --- Logic ---

  Future<void> increment(String id) async {
    // Find grade first to log event
    final gradeIndex = state.indexWhere((g) => g.id == id);
    if (gradeIndex != -1) {
      final grade = state[gradeIndex];
      // Log event if session active
      if (_currentSession != null) {
        final event = SessionEvent(
          timestamp: DateTime.now(),
          gradeId: grade.id,
          gradeLabel: grade.label,
        );
        _currentSession = _currentSession!.copyWith(
          events: [..._currentSession!.events, event],
        );
      }
    }

    state = [
      for (final grade in state)
        if (grade.id == id)
          grade.copyWith(count: grade.count + 1)
        else
          grade
    ];
    _updateSession();
    
    ref.read(consecutiveSendsProvider.notifier).increment();
  }

  Future<void> decrement(String id) async {
    state = [
      for (final grade in state)
        if (grade.id == id && grade.count > 0)
          grade.copyWith(count: grade.count - 1)
        else
          grade
    ];
    _updateSession();
  }

  Future<void> addRow(String label) async {
    state = [
      ...state,
      GradeCount(id: const Uuid().v4(), label: label),
    ];
    _updateSession();
  }
  
  // Public method to force save (e.g. when timer pauses/starts)
  Future<void> saveSessionState() async {
    await _updateSession();
  }

  Future<void> _updateSession() async {
    if (_currentSession != null) {
      // Fetch latest timer state
      final timerState = ref.read(timerProvider);
      
      print('DEBUG: Updating session storage. Timer Running: ${timerState.isRunning}');
      
      _currentSession = Session(
        id: _currentSession!.id,
        startTime: _currentSession!.startTime,
        durationMinutes: _currentSession!.durationMinutes,
        completedTime: _currentSession!.completedTime,
        // Save Timer State
        timerTargetEndTime: timerState.targetEndTime, 
        timerRemainingSeconds: timerState.targetEndTime == null ? timerState.remaining.inSeconds : null,
        
        grades: state,
        logs: _currentSession!.logs,
        events: _currentSession!.events,
      );
      await _repository.saveSession(_currentSession!);
    }
  }
}

final trackerProvider = NotifierProvider<TrackerNotifier, List<GradeCount>>(TrackerNotifier.new);

// ... existing providers ...
final totalCountProvider = Provider<int>((ref) {
  final grades = ref.watch(trackerProvider);
  return grades.fold(0, (sum, item) => sum + item.count);
});

final consecutiveSendsProvider = NotifierProvider<ConsecutiveSendsNotifier, int>(ConsecutiveSendsNotifier.new);

class ConsecutiveSendsNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void increment() {
    state++;
    if (state >= 3) {
      ref.read(restTimerProvider.notifier).trigger();
      state = 0;
    }
  }
}
class ActiveSessionNotifier extends Notifier<Session?> {
  @override
  Session? build() => null;
  
  void set(Session? session) {
    state = session;
  }
}

final activeSessionStatusProvider = NotifierProvider<ActiveSessionNotifier, Session?>(ActiveSessionNotifier.new);
