import 'package:flutter_test/flutter_test.dart';
import 'package:bbro/features/max_hang/logic/max_hang_reducer.dart';
import 'package:bbro/features/max_hang/logic/max_hang_state.dart';
import 'package:bbro/features/session/data/event_models.dart';

void main() {
  group('Max Hang Reducer', () {
    test('Initial State', () {
      final state = const MaxHangState();
      expect(state.phase, MaxHangPhase.idle);
      expect(state.setsCompleted, 0);
    });

    test('Start Session -> Idle', () {
      final now = DateTime.now().toUtc();
      final event = MaxHangStartedEvent(occurredAt: now);
      final state = maxHangReducer(const MaxHangState(), [event]);
      
      expect(state.phase, MaxHangPhase.idle);
      expect(state.sessionStartTime, now);
    });

    test('Idle -> Prepare', () {
      final now = DateTime.now().toUtc();
      final event = MaxHangPhaseStartedEvent(occurredAt: now, phase: 'prepare');
      final state = maxHangReducer(const MaxHangState(), [event]);
      
      expect(state.phase, MaxHangPhase.prepare);
      expect(state.phaseStartTime, now);
    });

    test('Prepare -> Hanging', () {
      final startState = const MaxHangState(phase: MaxHangPhase.prepare);
      final now = DateTime.now().toUtc();
      final event = MaxHangPhaseStartedEvent(occurredAt: now, phase: 'hanging');
      final state = maxHangReducer(startState, [event]);
      
      expect(state.phase, MaxHangPhase.hanging);
      expect(state.phaseStartTime, now);
    });

    test('Hanging -> Resting (Increments Sets)', () {
      final startState = const MaxHangState(phase: MaxHangPhase.hanging, setsCompleted: 0);
      final now = DateTime.now().toUtc();
      final event = MaxHangPhaseStartedEvent(occurredAt: now, phase: 'resting');
      final state = maxHangReducer(startState, [event]);
      
      expect(state.phase, MaxHangPhase.resting);
      expect(state.setsCompleted, 1);
    });

    test('Resting -> Prepare (No Increment)', () {
      final startState = const MaxHangState(phase: MaxHangPhase.resting, setsCompleted: 1);
      final now = DateTime.now().toUtc();
      final event = MaxHangPhaseStartedEvent(occurredAt: now, phase: 'prepare');
      final state = maxHangReducer(startState, [event]);
      
      expect(state.phase, MaxHangPhase.prepare);
      expect(state.setsCompleted, 1);
    });

    test('Adjust Sets', () {
      final startState = const MaxHangState(setsCompleted: 5);
      final now = DateTime.now().toUtc();
      final event = MaxHangSetAdjustedEvent(occurredAt: now, newSetCount: 3);
      final state = maxHangReducer(startState, [event]);
      
      expect(state.setsCompleted, 3);
    });

    test('Update Settings', () {
      final startState = const MaxHangState(prepDurationSeconds: 10);
      final now = DateTime.now().toUtc();
      final event = MaxHangSettingsUpdatedEvent(occurredAt: now, prepDurationSeconds: 20);
      final state = maxHangReducer(startState, [event]);
      
      expect(state.prepDurationSeconds, 20);
      // Others should remain default if null in event? 
      // Wait, my reducer logic was:
      // state = state.copyWith(prep: event.prep...)
      // The event fields are nullable.
      // CopyWith uses `?? this.prep`.
      // The event fields if null passed to copyWith would mean "no change" if I implemented copyWith correctly?
      // No, `state.copyWith(prep: event.prep)` where event.prep is null...
      // `state.copyWith({int? prep})` -> `prep: prep ?? this.prep`.
      // So if I pass null, it keeps existing. Correct.
      expect(state.hangDurationSeconds, 10); // Default
    });
  });
}
