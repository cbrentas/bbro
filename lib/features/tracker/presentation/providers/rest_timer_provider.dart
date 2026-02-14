
import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';




class RestTimerState {
  final DateTime? targetEndTime;
  final Duration remaining;
  final bool isVisible; // Auto-shows when triggered

  RestTimerState({
    this.targetEndTime,
    required this.remaining,
    this.isVisible = false,
  });
  
  bool get isRunning => targetEndTime != null;

  RestTimerState copyWith({
    DateTime? targetEndTime,
    Duration? remaining,
    bool? isVisible,
  }) {
    return RestTimerState(
      targetEndTime: targetEndTime ?? this.targetEndTime,
      remaining: remaining ?? this.remaining,
      isVisible: isVisible ?? this.isVisible,
    );
  }
}

class RestTimerNotifier extends Notifier<RestTimerState> {
  Timer? _timer;
  static const Duration defaultDuration = Duration(minutes: 3);
  // ignore: unused_field


  @override
  RestTimerState build() {
    ref.onDispose(() {
      _timer?.cancel();
    });
    return RestTimerState(remaining: defaultDuration);
  }

  void trigger() {
    print('DEBUG: Triggering Rest Timer');
    start();
  }

  void start() {
    if (state.isRunning) return;
    
    final now = DateTime.now();
    // If we had remaining time, use it, otherwise default
    final durationToUse = state.remaining.inSeconds > 0 && state.remaining < defaultDuration 
        ? state.remaining 
        : defaultDuration;
        
    final target = now.add(durationToUse);
    
    state = RestTimerState(
      targetEndTime: target,
      remaining: durationToUse,
      isVisible: true,
    );
    _startTicker();
  }
  
  // Used for "Review/Play" button if paused
  void resume() {
     start();
  }

  void stop() {
    _timer?.cancel();
    // When stopping manually, we just clear the target but keep "remaining" as is? 
    // Or do we reset? Usually "Stop" entails reset or finish.
    // User requirement: "runs out or stops".
    
    state = RestTimerState(
       targetEndTime: null, // Paused/Stopped
       remaining: state.remaining, // Keep current for display
       isVisible: false, // Hide
    );
  }

  void reset() {
    _timer?.cancel();
    state = RestTimerState(
      targetEndTime: null,
      remaining: defaultDuration,
      isVisible: false,
    );
  }

  void close() {
    stop();
    state = state.copyWith(isVisible: false);
  }

  void _startTicker() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.targetEndTime == null) {
        timer.cancel();
        return;
      }
      
      final now = DateTime.now();
      final difference = state.targetEndTime!.difference(now);
      
      if (difference.isNegative) {
        timer.cancel();
        state = RestTimerState(
          targetEndTime: null, // Finished
          remaining: Duration.zero,
          isVisible: false, // Hide which triggers Mitbo
        );
      } else {
        state = state.copyWith(remaining: difference);
      }
    });
  }
}

final restTimerProvider = NotifierProvider<RestTimerNotifier, RestTimerState>(RestTimerNotifier.new);
