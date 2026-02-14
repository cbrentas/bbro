import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as drift;
import '../../../core/database/app_database.dart';
import '../data/event_models.dart';
import 'event_reducer.dart';

/// Provider for the Database (Single Instance)
final databaseProvider = Provider<AppDatabase>((ref) => AppDatabase());

/// Provider for the SessionController
final sessionControllerProvider = StateNotifierProvider<SessionController, SessionState>((ref) {
  return SessionController(ref.watch(databaseProvider));
});

class SessionController extends StateNotifier<SessionState> {
  final AppDatabase db;
  String? _currentSessionId;

  SessionController(this.db) : super(const SessionState());

  /// Restores state if app was killed.
  /// Call this when the app starts.
  Future<void> restoreLastSession() async {
      // Find the most recent 'active' session from the database.
      final lastEvent = await (db.select(db.eventLog)
        ..orderBy([(t) => drift.OrderingTerm(expression: t.id, mode: drift.OrderingMode.desc)])
        ..limit(1))
        .getSingleOrNull();
        
      if (lastEvent != null) {
          final lastSessionId = lastEvent.sessionId;
          // Check if this session is ended.
          final sessionEvents = await (db.select(db.eventLog)
            ..where((t) => t.sessionId.equals(lastSessionId))
            ..orderBy([(t) => drift.OrderingTerm(expression: t.id)])).get();
            
          final appEvents = sessionEvents.map((e) => AppEvent.fromJson(jsonDecode(e.payload))).toList();
          final restoredState = reduce(appEvents);
          
          if (restoredState.endTime == null) {
              // It's still active!
              _currentSessionId = lastSessionId;
              state = restoredState;
          }
      }
  }

  Future<void> startSession() async {
    final id = const Uuid().v4();
    _currentSessionId = id;
    final event = SessionStartedEvent(occurredAt: DateTime.now().toUtc());
    await _append(event);
  }

  Future<void> resumeSession(String sessionId) async {
    _currentSessionId = sessionId;
    final events = await (db.select(db.eventLog)
      ..where((t) => t.sessionId.equals(sessionId))
      ..orderBy([(t) => drift.OrderingTerm(expression: t.id)]))
      .get();

    final appEvents = events.map((e) => AppEvent.fromJson(jsonDecode(e.payload))).toList();
    state = reduce(appEvents);
    await _append(SessionResumedEvent(occurredAt: DateTime.now().toUtc()));
  }

  Future<void> logClimb(String grade) async {
    if (_currentSessionId == null) await startSession(); // Auto-start if needed
    
    final event = ClimbLoggedEvent(
      occurredAt: DateTime.now().toUtc(),
      climbUuid: const Uuid().v4(),
      grade: grade,
    );
    await _append(event);

    // Auto-start timer (default 2 mins)
    await _append(RestTimerStartedEvent(
      occurredAt: DateTime.now().toUtc(),
      durationSeconds: 120,
      startReason: 'auto_log',
      linkedClimbUuid: event.climbUuid,
    ));
  }

  Future<void> undoLast() async {
    if (state.climbs.isEmpty) return;
    final lastClimb = state.climbs.last;
    await _undoClimb(lastClimb.climbUuid);
  }

  Future<void> undoLastClimbOfGrade(String grade) async {
    // Find last climb of this grade
    final reversed = state.climbs.reversed;
    try {
        final target = reversed.firstWhere((c) => c.grade == grade);
        await _undoClimb(target.climbUuid);
    } catch (e) {
        // Not found, ignore
    }
  }

  Future<void> _undoClimb(String climbUuid) async {
    final event = ClimbUndoneEvent(
      occurredAt: DateTime.now().toUtc(),
      targetClimbUuid: climbUuid,
    );
    await _append(event);
  }

  Future<void> endSession() async {
    if (_currentSessionId == null) return;
    
    final event = SessionEndedEvent(
      occurredAt: DateTime.now().toUtc(),
      totalSends: state.totalSends,
      maxGrade: state.maxGrade,
      durationSeconds: DateTime.now().difference(state.startTime ?? DateTime.now()).inSeconds,
    );
    await _append(event);
    
    // Clear local state used for UI
    _currentSessionId = null;
    state = const SessionState();
  }

  Future<void> _append(AppEvent event) async {
    if (_currentSessionId == null) return; 

    // 1. Write to DB
    await db.insertEvent(EventLogCompanion.insert(
      sessionId: _currentSessionId!,
      eventType: event.eventType,
      occurredAt: event.occurredAt,
      payload: jsonEncode(event.toJson()),
    ));

    // 2. Re-read all events for this session to update state (Append-Only source of truth)
    final events = await (db.select(db.eventLog)
      ..where((t) => t.sessionId.equals(_currentSessionId!))
      ..orderBy([(t) => drift.OrderingTerm(expression: t.id)]))
      .get(); 

    // Parse events
    final appEvents = events.map((e) => AppEvent.fromJson(jsonDecode(e.payload))).toList();

    // Reduce
    state = reduce(appEvents);
  }
}
