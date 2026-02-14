import 'dart:async';

class TimerSurvival {
  /// Calculates the remaining seconds for a timer.
  /// 
  /// [now]: Current system time (UTC).
  /// [startTime]: When the timer started (UTC).
  /// [originalDuration]: Initial duration in seconds.
  /// [adjustments]: Total seconds added/removed.
  static int remainingSeconds({
    required DateTime now,
    required DateTime startTime,
    required int originalDuration,
    required int adjustments,
  }) {
    final targetTime = startTime.add(Duration(seconds: originalDuration + adjustments));
    final difference = targetTime.difference(now);
    
    if (difference.isNegative) {
      return 0; // Timer finished
    }
    return difference.inSeconds;
  }
}
