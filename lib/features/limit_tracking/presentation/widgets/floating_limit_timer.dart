import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/limit_timer_provider.dart';

class FloatingLimitTimer extends ConsumerWidget {
  const FloatingLimitTimer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(limitTimerProvider);
    final notifier = ref.read(limitTimerProvider.notifier);

    final minutes = timerState.remaining.inMinutes;
    final seconds = timerState.remaining.inSeconds % 60;
    final timeStr = '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(timerState.isExpanded ? 24 : 32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header / Collapsed View
          InkWell(
            onTap: notifier.toggleExpand,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                 Icon(Icons.timer, color: Theme.of(context).colorScheme.onPrimaryContainer),
                 const SizedBox(width: 8),
                 Text(
                   timeStr,
                   style: TextStyle(
                     fontWeight: FontWeight.bold,
                     fontSize: 18,
                     color: Theme.of(context).colorScheme.onPrimaryContainer,
                     fontFamily: 'monospace',
                   ),
                 ),
                 if (timerState.isExpanded) ...[
                   const SizedBox(width: 8),
                   Icon(Icons.keyboard_arrow_down, color: Theme.of(context).colorScheme.onPrimaryContainer),
                 ]
              ],
            ),
          ),
          
          // Expanded Controls
          if (timerState.isExpanded) ...[
            const SizedBox(height: 12),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton.filled(
                  onPressed: () {
                     if (timerState.isRunning) {
                       notifier.stop();
                     } else {
                       notifier.start();
                     }
                  },
                  icon: Icon(timerState.isRunning ? Icons.pause : Icons.play_arrow),
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  onPressed: () {
                    // Show dialog to set time
                    showDialog(
                      context: context,
                      builder: (c) => _SetTimeDialog(ref: ref),
                    );
                  },
                  icon: const Icon(Icons.edit),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _SetTimeDialog extends StatefulWidget {
  final WidgetRef ref;
  const _SetTimeDialog({required this.ref});

  @override
  State<_SetTimeDialog> createState() => _SetTimeDialogState();
}

class _SetTimeDialogState extends State<_SetTimeDialog> {
  int _minutes = 3;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Set Timer Duration'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$_minutes Minutes', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Slider(
            value: _minutes.toDouble(),
            min: 1,
            max: 15,
            divisions: 14,
            onChanged: (val) => setState(() => _minutes = val.toInt()),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            widget.ref.read(limitTimerProvider.notifier).setDuration(Duration(minutes: _minutes));
            Navigator.pop(context);
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
