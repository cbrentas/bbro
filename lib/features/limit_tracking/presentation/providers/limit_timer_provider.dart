import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LimitTimerState {
  final DateTime? targetEndTime; // If non-null, timer is running
  final Duration initialDuration; // Duration set by user (default 3m)
  final Duration remaining;      // Current remaining time for display
  final bool isExpanded;         // UI state

  LimitTimerState({
    this.targetEndTime,
    required this.initialDuration,
    required this.remaining,
    this.isExpanded = false,
  });

  bool get isRunning => targetEndTime != null;

  LimitTimerState copyWith({
    DateTime? targetEndTime,
    Duration? initialDuration,
    Duration? remaining,
    bool? isExpanded,
  }) {
    return LimitTimerState(
      targetEndTime: targetEndTime ?? this.targetEndTime,
      initialDuration: initialDuration ?? this.initialDuration,
      remaining: remaining ?? this.remaining,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }
}

class LimitTimerNotifier extends Notifier<LimitTimerState> {
  Timer? _ticker;
  static const String _keyTargetTime = 'limit_timer_target';
  static const String _keyDuration = 'limit_timer_duration'; // Save user preference

  @override
  LimitTimerState build() {
    // Initialize with default, then load async
    _loadState();
    return LimitTimerState(
      initialDuration: const Duration(minutes: 3), 
      remaining: const Duration(minutes: 3),
    );
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    final targetStr = prefs.getString(_keyTargetTime);
    final durationSecs = prefs.getInt(_keyDuration) ?? 180; // Default 3m
    
    final initialDuration = Duration(seconds: durationSecs);
    DateTime? targetEndTime;
    Duration remaining = initialDuration;

    if (targetStr != null) {
      targetEndTime = DateTime.parse(targetStr);
      final now = DateTime.now();
      if (targetEndTime.isAfter(now)) {
        remaining = targetEndTime.difference(now);
        _startTicker();
      } else {
        // Finished while away
        targetEndTime = null;
        remaining = Duration.zero;
        await prefs.remove(_keyTargetTime);
      }
    }

    state = LimitTimerState(
      targetEndTime: targetEndTime,
      initialDuration: initialDuration,
      remaining: remaining,
    );
  }

  Future<void> setDuration(Duration duration) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyDuration, duration.inSeconds);
    
    // If running, do we restart? No, just update setting for next time.
    // If stopped, update display.
    if (!state.isRunning) {
      state = state.copyWith(
        initialDuration: duration,
        remaining: duration,
      );
    } else {
       state = state.copyWith(initialDuration: duration);
    }
  }

  Future<void> start() async {
    if (state.isRunning) return;

    final now = DateTime.now();
    // Use currently displayed remaining if < initial (resume logic?) 
    // OR just restart full duration? Requirements imply "keep running", usually implies start fresh or resume.
    // Let's go with: Start fresh from Initial Duration if 0 or full, otherwise Resume?
    // User: "Timer that user can set to keep running... default 3 min"
    // Let's treat "Start" as "Start Countdown of Duration".
    
    final target = now.add(state.initialDuration);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyTargetTime, target.toIso8601String());

    state = state.copyWith(
      targetEndTime: target,
      remaining: state.initialDuration,
    );
    _startTicker();
  }

  Future<void> stop() async {
    _ticker?.cancel();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyTargetTime);

    state = state.copyWith(
      targetEndTime: null, // this makes isRunning false
      remaining: state.initialDuration, // Reset to full? or Keep "stopped" value? 
      // Usually stop = reset. Pause = persistent. User asked for "Persist...".
      // Let's implement Reset on Stop.
    );
  }
  
  void toggleExpand() {
    state = state.copyWith(isExpanded: !state.isExpanded);
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.targetEndTime == null) {
        timer.cancel();
        return;
      }

      final now = DateTime.now();
      final difference = state.targetEndTime!.difference(now);

      if (difference.isNegative) {
        timer.cancel();
        _clearPersistence();
        state = state.copyWith(
          targetEndTime: null,
          remaining: Duration.zero,
        );
        // Play sound/vibrate here? 
      } else {
        state = state.copyWith(remaining: difference);
      }
    });
  }
  
  Future<void> _clearPersistence() async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_keyTargetTime);
  }
}

final limitTimerProvider = NotifierProvider<LimitTimerNotifier, LimitTimerState>(LimitTimerNotifier.new);
