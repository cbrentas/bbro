
import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vibration/vibration.dart';

class TimerState {
  final DateTime? targetEndTime; // If null, timer is PAUSED (or not started)
  final Duration totalDuration;
  final Duration remaining;
  final bool isFinished;

  TimerState({
    this.targetEndTime,
    required this.totalDuration,
    required this.remaining,
    this.isFinished = false,
  });

  bool get isRunning => targetEndTime != null && !isFinished;
}

class TimerNotifier extends Notifier<TimerState> {
  Timer? _ticker;
  // ignore: unused_field


  @override
  TimerState build() {
    ref.onDispose(() {
      _ticker?.cancel();
    });
    return TimerState(
      totalDuration: const Duration(hours: 2),
      remaining: const Duration(hours: 2),
    );
  }

  void initializeFromSession(DateTime startTime, int durationMinutes, {DateTime? targetEndTime, int? remainingSeconds}) {
    print('DEBUG: Init Timer. Start: $startTime, Target: $targetEndTime, Remaining: $remainingSeconds');
    final duration = Duration(minutes: durationMinutes);
    final now = DateTime.now();
    
    // Case 1: Session was RUNNING
    if (targetEndTime != null) {
      if (now.isAfter(targetEndTime)) {
         // Finished while closed
         state = TimerState(
           targetEndTime: targetEndTime,
           totalDuration: duration,
           remaining: Duration.zero,
           isFinished: true,
         );
      } else {
         // Still running
         state = TimerState(
           targetEndTime: targetEndTime,
           totalDuration: duration,
           remaining: targetEndTime.difference(now),
           isFinished: false,
         );
         _startTicker();
      }
      return;
    }
    
    // Case 2: Session was PAUSED
    if (remainingSeconds != null) {
      state = TimerState(
        targetEndTime: null, // Paused
        totalDuration: duration,
        remaining: Duration(seconds: remainingSeconds),
        isFinished: false,
      );
      return;
    }
    
    // Case 3: New or Legacy Session (Default to active/paused full duration)
    // If it's a legacy session without new fields, we might want to default to Paused Full Duration
    // OR try to calculate based on start time?
    // User wanted "Session timer should not start when I click on a new session", so Paused Full Duration is safe.
    
    state = TimerState(
      targetEndTime: null, // Start Paused
      totalDuration: duration,
      remaining: duration, 
      isFinished: false,
    );
  }

  void setDuration(Duration duration) {
    state = TimerState(
      totalDuration: duration,
      remaining: duration,
    );
  }

  void start() {
    print('DEBUG: Starting/Resuming Timer');
    if (state.isRunning) return;
    
    final now = DateTime.now();
    final target = now.add(state.remaining);
    
    state = TimerState(
      targetEndTime: target,
      totalDuration: state.totalDuration,
      remaining: state.remaining,
    );
    _startTicker();
  }

  void pause() {
    if (!state.isRunning) return;
    _ticker?.cancel();
    
    final now = DateTime.now();
    // Calculate what's actual remaining right now
    final currentRemaining = state.targetEndTime!.difference(now);
    
    state = TimerState(
      targetEndTime: null, // Paused
      totalDuration: state.totalDuration,
      remaining: currentRemaining.isNegative ? Duration.zero : currentRemaining,
    );
  }

  void stop() {
    _ticker?.cancel();
    state = TimerState(
      targetEndTime: null,
      totalDuration: state.totalDuration,
      remaining: Duration.zero,
      isFinished: true,
    );
  }
  
  void resetAck() {
      // Just clear finished flag
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.targetEndTime == null) {
        timer.cancel();
        return;
      }
      
      final now = DateTime.now();
      final remaining = state.targetEndTime!.difference(now);
      
      if (remaining.isNegative) {
        timer.cancel();
        state = TimerState(
          targetEndTime: state.targetEndTime,
          totalDuration: state.totalDuration,
          remaining: Duration.zero,
          isFinished: true,
        );
        _vibrate();
      } else {
        state = TimerState(
          targetEndTime: state.targetEndTime,
          totalDuration: state.totalDuration,
          remaining: remaining,
        );
      }
    });
  }

  Future<void> _vibrate() async {
    try {
      if (await Vibration.hasVibrator() == true) {
        Vibration.vibrate(pattern: [500, 1000, 500, 1000]);
      }
    } catch (e) {
      print('Vibration failed: $e');
    }
  }
}

final timerProvider = NotifierProvider<TimerNotifier, TimerState>(TimerNotifier.new);
