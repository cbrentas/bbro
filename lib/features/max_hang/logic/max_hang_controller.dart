import 'dart:async';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as drift;
import '../../../core/database/app_database.dart';
import '../../session/data/event_models.dart';
import '../../session/logic/session_controller.dart'; // for databaseProvider
import 'max_hang_state.dart';
import 'max_hang_reducer.dart';

final maxHangControllerProvider = StateNotifierProvider<MaxHangController, MaxHangState>((ref) {
  return MaxHangController(ref.watch(databaseProvider));
});

class MaxHangController extends StateNotifier<MaxHangState> {
  final AppDatabase db;
  String? _currentSessionId;
  Timer? _ticker;

  MaxHangController(this.db) : super(const MaxHangState()) {
      _restoreState();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
  
  Future<void> _restoreState() async {
      // 1. Find the latest 'max_hang_started' event
      final startEvents = await (db.select(db.eventLog)
        ..where((t) => t.eventType.equals('max_hang_started'))
        ..orderBy([(t) => drift.OrderingTerm(expression: t.occurredAt, mode: drift.OrderingMode.desc)])
        ..limit(1))
        .get();
        
      if (startEvents.isEmpty) return;
      
      final lastStart = startEvents.first;
      final sessionId = lastStart.sessionId;
      
      // 2. Check if this session has an 'ended' event
      final endEvents = await (db.select(db.eventLog)
        ..where((t) => t.sessionId.equals(sessionId) & t.eventType.equals('max_hang_ended'))
        ..limit(1))
        .get();
        
      if (endEvents.isNotEmpty) {
          // It finished. We might want to load the "Last Session Stats" for the UI startup screen?
          // TODO: Load last stats into state if desired, but for now just ensure we don't resume it.
          // Maybe just set setsCompleted to show off?
          return;
      }
      
      // 3. It's an active session! Restore it.
      _currentSessionId = sessionId;
      
      final events = await (db.select(db.eventLog)
        ..where((t) => t.sessionId.equals(sessionId))
        ..orderBy([(t) => drift.OrderingTerm(expression: t.id)]))
        .get();

      final appEvents = events.map((e) => AppEvent.fromJson(jsonDecode(e.payload))).toList();
      state = maxHangReducer(const MaxHangState(), appEvents);
      
      // 4. Resume logic (Ticker)
      // If we are resumed and NOT paused, we should start the ticker.
      // If we are finished (logic handled above), we don't.
      if (state.phase != MaxHangPhase.finished && state.phase != MaxHangPhase.idle) {
           _startTicker();
      }
      
      // Corner case: If we were "Running" but app killed, do we treat as "Paused"?
      // User didn't request that ("persist screen lock").
      // But if app was killed, "elapsed" time naturally jumped.
      // The state machine handles elapsed time based on timestamps, so it will seemingly "fast forward" or just be correct.
      // E.g. Started Hang at 10:00:00 (Duration 10s). App killed. App open at 10:00:15.
      // _checkTransitions -> elapsed = 15s. > 10s. -> Transition to Rest.
      // This is correct behavior.
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _checkTransitions());
  }

  void _checkTransitions() {
    if (state.phase == MaxHangPhase.idle || state.phase == MaxHangPhase.finished) return;

    final now = DateTime.now().toUtc();
    final elapsed = now.difference(state.phaseStartTime ?? now).inSeconds;

    if (state.phase == MaxHangPhase.prepare) {
      if (elapsed >= state.prepDurationSeconds) {
        _transitionTo(MaxHangPhase.hanging);
      }
    } else if (state.phase == MaxHangPhase.hanging) {
      if (elapsed >= state.hangDurationSeconds) {
        _transitionTo(MaxHangPhase.resting);
      }
    }
    // Resting does NOT auto-transition to Prepare. User must tap "Start Hang".
  }

  Future<void> startSession() async {
    final id = const Uuid().v4();
    _currentSessionId = id;
    _startTicker();
    
    final event = MaxHangStartedEvent(occurredAt: DateTime.now().toUtc());
    await _append(event);
  }

  Future<void> startHang() async {
    // If not in session, start one? Or assume session started?
    if (_currentSessionId == null) await startSession();

    // If Resting or Idle -> Prepare
    if (state.phase == MaxHangPhase.idle || state.phase == MaxHangPhase.resting) {
        _transitionTo(MaxHangPhase.prepare);
    }
  }

  Future<void> cancelPhase() async {
      // If Preparing or Hanging, go back to Idle (or Resting?)
      // User requirement: "User may cancel PREPARE and HANGING early."
      // If we are in PREPARE, maybe go back to PREVIOUS state?
      // If we are in HANGING, maybe go to RESTING (but without counting set?) or IDLE?
      // Let's go to IDLE for now as a "Stop" action. Or RESTING if they just messed up the start.
      // Let's go to IDLE effectively "pausing" the flow, but keeping session open.
      
      final event = MaxHangPhaseStartedEvent(
        occurredAt: DateTime.now().toUtc(),
        phase: 'idle',
      );
      await _append(event);
  }
  
  Future<void> pauseHubSession() async {
      if (_currentSessionId == null) return;
      final event = MaxHangPausedEvent(occurredAt: DateTime.now().toUtc());
      await _append(event);
  }

  Future<void> resumeHubSession() async {
      if (_currentSessionId == null) return;
      final event = MaxHangResumedEvent(occurredAt: DateTime.now().toUtc());
      await _append(event);
  }

  Future<void> finishHubSession() async {
      // Renamed from endSession to match plan, but endSession was already here.
      // Let's keep endSession or forward to it.
      await endSession();
  }

  Future<void> endSession() async {
      if (_currentSessionId == null) return;
      _ticker?.cancel();
      
      final event = MaxHangEndedEvent(
          occurredAt: DateTime.now().toUtc(),
          totalSets: state.setsCompleted,
          durationSeconds: DateTime.now().difference(state.sessionStartTime ?? DateTime.now()).inSeconds,
      );
      await _append(event);
      
      _currentSessionId = null;
      // We rely on the reducer to set phase=finished. 
      // The UI will see phase=finished/sessionEndTime!=null and show "Start" screen.
  }

  Future<void> adjustSets(int newCount) async {
       if (_currentSessionId == null) return;
       final event = MaxHangSetAdjustedEvent(
           occurredAt: DateTime.now().toUtc(),
           newSetCount: newCount,
       );
       await _append(event);
  }

  Future<void> updateSettings({int? prep, int? hang, int? rest}) async {
      if (_currentSessionId == null) return;
      
      final event = MaxHangSettingsUpdatedEvent(
          occurredAt: DateTime.now().toUtc(),
          prepDurationSeconds: prep,
          hangDurationSeconds: hang,
          restDurationSeconds: rest,
      );
      await _append(event);
  }

  Future<void> _transitionTo(MaxHangPhase phase) async {
      String phaseStr;
      switch (phase) {
          case MaxHangPhase.prepare: phaseStr = 'prepare'; break;
          case MaxHangPhase.hanging: phaseStr = 'hanging'; break;
          case MaxHangPhase.resting: phaseStr = 'resting'; break;
          case MaxHangPhase.idle: phaseStr = 'idle'; break;
          case MaxHangPhase.finished: phaseStr = 'finished'; break;
      }
      
      final event = MaxHangPhaseStartedEvent(
          occurredAt: DateTime.now().toUtc(),
          phase: phaseStr,
      );
      await _append(event);
      
      // Haptics
      if (phase == MaxHangPhase.hanging || phase == MaxHangPhase.resting) {
          // Start of HANG or End of HANG (Start of REST)
          HapticFeedback.heavyImpact();
      }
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

    // 2. Re-read and Reduce (Source of Truth)
    // We could optimize this by just applying the reducer to current state + new event
    // But re-reading ensures strict consistency if we had other writers (we don't really).
    // For now, let's optimize to just apply locally for speed, 
    // BUT the request said "Explicit state machine... Single ticker driving timestamps." 
    // Consistency is safer.
    
    final events = await (db.select(db.eventLog)
      ..where((t) => t.sessionId.equals(_currentSessionId!))
      ..orderBy([(t) => drift.OrderingTerm(expression: t.id)]))
      .get();

    final appEvents = events.map((e) => AppEvent.fromJson(jsonDecode(e.payload))).toList();
    state = maxHangReducer(const MaxHangState(), appEvents); // Always reduce from initial? Or persist snapshot?
    // Reducing from scratch ensures correctness.
  }
}
