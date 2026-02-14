import 'package:equatable/equatable.dart';
import '../data/event_models.dart';

class SessionState extends Equatable {
  final bool isActive;
  final DateTime? startTime;
  final DateTime? endTime;
  final List<ClimbLoggedEvent> climbs; // Only active climbs (undone removed)
  
  // Timer State
  final bool isTimerRunning;
  final DateTime? timerStartTime;
  final int timerOriginalDuration;
  final int timerAdjustments; // Seconds added/removed

  const SessionState({
    this.isActive = false,
    this.startTime,
    this.endTime,
    this.climbs = const [],
    this.isTimerRunning = false,
    this.timerStartTime,
    this.timerOriginalDuration = 0,
    this.timerAdjustments = 0,
  });

  /// The V-Points score (sum of all climbs).
  /// Assuming V0=0, V1=1, etc. Simple parsing for now.
  int get vPoints {
    int total = 0;
    for (var climb in climbs) {
      // Parse "V3" -> 3. "VB" -> 0.
      final grade = climb.grade.toUpperCase();
      if (grade.startsWith('V')) {
        final numPart = grade.substring(1);
        final val = int.tryParse(numPart) ?? 0;
        total += val;
      }
    }
    return total;
  }
  
  int get totalSends => climbs.length;
  
  String get maxGrade {
    if (climbs.isEmpty) return '-';
    // Simple lexicographical sort isn't perfect for V10 vs V2, need numeric value.
    // Re-use logic for now.
    var maxG = 0;
    var maxStr = '-';
    for (var climb in climbs) {
        final grade = climb.grade.toUpperCase();
        if (grade.startsWith('V')) {
            final numPart = grade.substring(1);
            final val = int.tryParse(numPart) ?? 0;
            if (val >= maxG) {
                maxG = val;
                maxStr = grade;
            }
        }
    }
    return maxStr;
  }
  
  /// Calculates the target time when the timer will finish.
  DateTime? get timerTargetTime {
    if (timerStartTime == null) return null;
    return timerStartTime!.add(Duration(seconds: timerOriginalDuration + timerAdjustments));
  }

  @override
  List<Object?> get props => [isActive, startTime, endTime, climbs, isTimerRunning, timerStartTime, timerOriginalDuration, timerAdjustments];
}

/// Pure function to derive state from event history.
SessionState reduce(List<AppEvent> events) {
  bool isActive = false;
  DateTime? startTime;
  DateTime? endTime;
  List<ClimbLoggedEvent> climbs = [];
  
  // Timer transient state
  bool isTimerRunning = false;
  DateTime? timerStartTime;
  int timerOriginalDuration = 0;
  int timerAdjustments = 0;

  for (final event in events) {
    if (event is SessionStartedEvent) {
      isActive = true;
      startTime = event.occurredAt;
      // Reset everything else
      climbs = []; 
      isTimerRunning = false;
      timerAdjustments = 0;
    } else if (event is SessionEndedEvent) {
      isActive = false;
      endTime = event.occurredAt;
      isTimerRunning = false;
    } else if (event is ClimbLoggedEvent) {
      climbs.add(event);
    } else if (event is ClimbUndoneEvent) {
      // Remove the specific climb instance if found
      climbs.removeWhere((c) => c.climbUuid == event.targetClimbUuid);
    } else if (event is RestTimerStartedEvent) {
      isTimerRunning = true;
      timerStartTime = event.occurredAt;
      timerOriginalDuration = event.durationSeconds;
      timerAdjustments = 0; // Reset adjustments on new timer
    } else if (event is RestTimerAdjustedEvent) {
      if (isTimerRunning) {
        timerAdjustments += event.addedSeconds;
      }
    } else if (event is RestTimerSkippedEvent) {
      isTimerRunning = false;
    } else if (event is SessionPausedEvent) {
       // Pause also pauses/stops timer?
       // ARCH: "Determine if we are in 'Paused' state (stops timer ticking)"
       // For V1 simpler logic: Pause just stops timer triggering?
       // Let's say Pause stops the timer "conceptually" but for now let's just say it's valid.
    }
  }

  return SessionState(
    isActive: isActive,
    startTime: startTime,
    endTime: endTime,
    climbs: List.unmodifiable(climbs),
    isTimerRunning: isTimerRunning,
    timerStartTime: timerStartTime,
    timerOriginalDuration: timerOriginalDuration,
    timerAdjustments: timerAdjustments,
  );
}
