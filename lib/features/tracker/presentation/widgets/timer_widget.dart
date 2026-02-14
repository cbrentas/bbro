
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/slide_to_action.dart';
import '../providers/timer_provider.dart';
import '../providers/tracker_provider.dart';

class TimerWidget extends ConsumerStatefulWidget {
  const TimerWidget({super.key});

  @override
  ConsumerState<TimerWidget> createState() => _TimerWidgetState();
}

class _TimerWidgetState extends ConsumerState<TimerWidget> {
  bool _showStopConfirmation = false;
  
  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(d.inHours);
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(timerProvider);
    final isActive = state.isRunning;
    
    return Column(
      children: [
        // Time Display
        Text(
          _formatDuration(state.remaining),
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            fontFamily: 'monospace',
            color: isActive 
                ? Theme.of(context).colorScheme.primary 
                : Colors.white54,
            shadows: isActive 
                ? [
                    Shadow(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
                      blurRadius: 10,
                    )
                  ]
                : [],
          ),
        ),
        const SizedBox(height: 16),
        
        // Controls
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Play / Pause Button
             IconButton(
               onPressed: () {
                 if (isActive) {
                   ref.read(timerProvider.notifier).pause();
                 } else {
                   ref.read(timerProvider.notifier).start();
                 }
                 // Trigger persistence
                 ref.read(trackerProvider.notifier).saveSessionState();
               },
               icon: Icon(
                 isActive ? Icons.pause_circle_filled : Icons.play_circle_fill,
                 size: 64,
                 color: isActive ? Colors.amber : Theme.of(context).colorScheme.primary,
               ),
             ),
             
             const SizedBox(width: 24),
             
             // Stop Button (Click to show Slider)
             if (!_showStopConfirmation)
               IconButton(
                 onPressed: () {
                    // Start confirmation mode
                    setState(() => _showStopConfirmation = true);
                 },
                 icon: const Icon(Icons.stop_circle_outlined, size: 48, color: Colors.redAccent),
               ),
          ],
        ),
        
        // Slide to Stop (Conditional)
        if (_showStopConfirmation) ...[
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               SlideToAction(
                 label: 'SLIDE TO STOP',
                 baseColor: Colors.redAccent,
                 width: 240,
                 onSlideComplete: () {
                   ref.read(timerProvider.notifier).stop();
                   ref.read(trackerProvider.notifier).saveSessionState();
                   setState(() => _showStopConfirmation = false);
                 },
               ),
               const SizedBox(width: 8),
               IconButton(
                 icon: const Icon(Icons.close, color: Colors.white54),
                 onPressed: () => setState(() => _showStopConfirmation = false),
               )
            ],
          ),
        ]
      ],
    );
  }
}
