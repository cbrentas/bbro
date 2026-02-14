import 'package:equatable/equatable.dart';

enum MaxHangPhase {
  idle,
  prepare,
  hanging,
  resting,
  finished,
}

class MaxHangState extends Equatable {
  final MaxHangPhase phase;
  final DateTime? phaseStartTime;
  final int setsCompleted;
  
  // Configuration (Default Duration Specs)
  final int prepDurationSeconds;
  final int hangDurationSeconds;
  final int restDurationSeconds;
  
  final DateTime? sessionStartTime;
  final DateTime? sessionEndTime;
  
  // V2: Lifecycle
  final bool isPaused;
  final Duration accumulatedPauseDuration; // Time spent paused
  final DateTime? lastPauseTime; // When did we start pausing?

  const MaxHangState({
    this.phase = MaxHangPhase.idle,
    this.phaseStartTime,
    this.setsCompleted = 0,
    this.prepDurationSeconds = 10,
    this.hangDurationSeconds = 10,
    this.restDurationSeconds = 180,
    this.sessionStartTime,
    this.sessionEndTime,
    this.isPaused = false,
    this.accumulatedPauseDuration = Duration.zero,
    this.lastPauseTime,
  });

  MaxHangState copyWith({
    MaxHangPhase? phase,
    DateTime? phaseStartTime,
    int? setsCompleted,
    int? prepDurationSeconds,
    int? hangDurationSeconds,
    int? restDurationSeconds,
    DateTime? sessionStartTime,
    DateTime? sessionEndTime,
    bool? isPaused,
    Duration? accumulatedPauseDuration,
    DateTime? lastPauseTime,
  }) {
    return MaxHangState(
      phase: phase ?? this.phase,
      phaseStartTime: phaseStartTime ?? this.phaseStartTime,
      setsCompleted: setsCompleted ?? this.setsCompleted,
      prepDurationSeconds: prepDurationSeconds ?? this.prepDurationSeconds,
      hangDurationSeconds: hangDurationSeconds ?? this.hangDurationSeconds,
      restDurationSeconds: restDurationSeconds ?? this.restDurationSeconds,
      sessionStartTime: sessionStartTime ?? this.sessionStartTime,
      sessionEndTime: sessionEndTime ?? this.sessionEndTime,
      isPaused: isPaused ?? this.isPaused,
      accumulatedPauseDuration: accumulatedPauseDuration ?? this.accumulatedPauseDuration,
      lastPauseTime: lastPauseTime ?? this.lastPauseTime,
    );
  }

  @override
  List<Object?> get props => [
        phase,
        phaseStartTime,
        setsCompleted,
        prepDurationSeconds,
        hangDurationSeconds,
        restDurationSeconds,
        sessionStartTime,
        sessionEndTime,
        isPaused,
        accumulatedPauseDuration,
        lastPauseTime,
      ];
}
