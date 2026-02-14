import '../../session/data/event_models.dart';
import 'max_hang_state.dart';

MaxHangState maxHangReducer(MaxHangState currentState, List<AppEvent> events) {
  var state = currentState;
  
  for (final event in events) {
    if (event is MaxHangStartedEvent) {
      state = state.copyWith(
        phase: MaxHangPhase.idle, // Starts in IDLE, waiting for user to tap Start Hang
        sessionStartTime: event.occurredAt,
        setsCompleted: 0,
        // Reset defaults if needed, or keep previous config? 
        // Let's assume defaults for now or load from user prefs if implemented
      );
    } else if (event is MaxHangPhaseStartedEvent) {
      final newPhase = _parsePhase(event.phase);
      
      // If entering RESTING from HANGING, increment sets
      int sets = state.setsCompleted;
      if (state.phase == MaxHangPhase.hanging && newPhase == MaxHangPhase.resting) {
          sets += 1;
      }
      
      state = state.copyWith(
        phase: newPhase,
        phaseStartTime: event.occurredAt,
        setsCompleted: sets,
      );
    } else if (event is MaxHangSettingsUpdatedEvent) {
       state = state.copyWith(
         prepDurationSeconds: event.prepDurationSeconds,
         hangDurationSeconds: event.hangDurationSeconds,
         restDurationSeconds: event.restDurationSeconds,
       );
    } else if (event is MaxHangSetAdjustedEvent) {
      state = state.copyWith(setsCompleted: event.newSetCount);
    } else if (event is MaxHangPausedEvent) {
        state = state.copyWith(
            isPaused: true,
            lastPauseTime: event.occurredAt,
        );
    } else if (event is MaxHangResumedEvent) {
        // Calculate accrued pause
        Duration accrued = state.accumulatedPauseDuration;
        if (state.lastPauseTime != null) {
            accrued += event.occurredAt.difference(state.lastPauseTime!);
        }
        
        state = state.copyWith(
            isPaused: false,
            lastPauseTime: null, // Reset
            accumulatedPauseDuration: accrued,
        );
    } else if (event is MaxHangEndedEvent) {
      state = state.copyWith(
        phase: MaxHangPhase.finished,
        sessionEndTime: event.occurredAt,
        // Keep sessionId? No, session is done.
        // But state usually reflects the LAST session until we start new.
      );
    }
  }
  return state;
}

MaxHangPhase _parsePhase(String phase) {
  switch (phase) {
    case 'prepare': return MaxHangPhase.prepare;
    case 'hanging': return MaxHangPhase.hanging;
    case 'resting': return MaxHangPhase.resting;
    case 'idle': return MaxHangPhase.idle;
    default: return MaxHangPhase.idle;
  }
}
