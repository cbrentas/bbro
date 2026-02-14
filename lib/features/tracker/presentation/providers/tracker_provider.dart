import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/grade_count.dart';
import '../../../session/logic/session_controller.dart';
import 'rest_timer_provider.dart';
import 'timer_provider.dart';

class TrackerNotifier extends Notifier<List<GradeCount>> {
  // We maintain a list of "Active Grades" (buckets) to show in the UI.
  // The counts are derived from SessionController state.
  List<GradeCount> _buckets = [
      GradeCount(id: const Uuid().v4(), label: 'V0'),
      GradeCount(id: const Uuid().v4(), label: 'V1'),
      GradeCount(id: const Uuid().v4(), label: 'V2'),
      GradeCount(id: const Uuid().v4(), label: 'V3'),
      GradeCount(id: const Uuid().v4(), label: 'V4'),
      GradeCount(id: const Uuid().v4(), label: 'V5'),
      GradeCount(id: const Uuid().v4(), label: 'V6'),
  ];

  @override
  List<GradeCount> build() {
    final sessionState = ref.watch(sessionControllerProvider);
    
    // Map climbs to counts
    final counts = <String, int>{};
    for (var climb in sessionState.climbs) {
      counts[climb.grade] = (counts[climb.grade] ?? 0) + 1;
    }
    
    // Update buckets with counts
    // Also ensure all grades in session are present in buckets (if we support dynamic adding)
    final newBuckets = <GradeCount>[];
    
    // 1. Existing buckets
    for (var bucket in _buckets) {
      final count = counts[bucket.label] ?? 0;
      newBuckets.add(bucket.copyWith(count: count));
      counts.remove(bucket.label); // Handled
    }
    
    // 2. New buckets from history (if any)
    for (var entry in counts.entries) {
      newBuckets.add(GradeCount(id: const Uuid().v4(), label: entry.key, count: entry.value));
      _buckets.add(newBuckets.last); // persist structure
    }
    
    return newBuckets;
  }

  Future<void> startNewSession(int durationMinutes) async {
    // SessionController handles creation logic
    await ref.read(sessionControllerProvider.notifier).startSession();
    
    // Initialize Timer
    ref.read(timerProvider.notifier).initializeFromSession(
      DateTime.now(), 
      durationMinutes,
    ); 
  }

  Future<void> increment(String id) async {
    final bucket = state.firstWhere((g) => g.id == id);
    await ref.read(sessionControllerProvider.notifier).logClimb(bucket.label);
    
    ref.read(consecutiveSendsProvider.notifier).increment();
  }

  Future<void> decrement(String id) async {
    final bucket = state.firstWhere((g) => g.id == id);
    if (bucket.count > 0) {
      await ref.read(sessionControllerProvider.notifier).undoLastClimbOfGrade(bucket.label);
    }
  }

  Future<void> addRow(String label) async {
    _buckets.add(GradeCount(id: const Uuid().v4(), label: label));
    ref.notifyListeners(); // Force rebuild
  }
  
  Future<void> updateSessionTitle(String sessionId, String newTitle) async {
     // Not supported in SessionController derived state yet
  }

  Future<void> finishSession() async {
     await ref.read(sessionControllerProvider.notifier).endSession();
     ref.read(timerProvider.notifier).stop();
  }

  /// Called by TimerWidget to force persistence.
  /// In Event Sourcing, events are persisted immediately, so this is a no-op 
  /// or can be used for extra safety/checkpointing if implemented.
  Future<void> saveSessionState() async {
    // No-op for now as SessionController auto-saves events.
  }
  
  Future<void> deleteSession(String sessionId) async {
      // Proxy to generic repository or controller if needed, 
      // but usually UI calls repository directly for history deletion.
      // If deleting ACTIVE session:
      final current = ref.read(sessionControllerProvider);
      // We don't have sessionId in SessionState easily available without query?
      // Actually SessionController has _currentSessionId but it's private.
      // But we can just call endSession if it matches?
      // For now, let's assume this is called from History screen.
      // Refactor: SessionsListScreen calls SessionRepository directly now.
  }
}

final trackerProvider = NotifierProvider<TrackerNotifier, List<GradeCount>>(TrackerNotifier.new);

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

// ActiveSessionStatusProvider 
class ActiveSessionNotifier extends Notifier<bool> {
  @override
  bool build() {
    return ref.watch(sessionControllerProvider).isActive;
  }
  void set(dynamic _) {} // No-op, derived
}
final activeSessionStatusProvider = NotifierProvider<ActiveSessionNotifier, bool>(ActiveSessionNotifier.new);
