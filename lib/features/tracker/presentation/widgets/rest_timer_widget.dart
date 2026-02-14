
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/rest_timer_provider.dart';

class RestTimerWidget extends ConsumerStatefulWidget {
  const RestTimerWidget({super.key});

  @override
  ConsumerState<RestTimerWidget> createState() => _RestTimerWidgetState();
}

class _RestTimerWidgetState extends ConsumerState<RestTimerWidget> {
  bool _isExpanded = false;

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(restTimerProvider);
    
    if (!state.isVisible) return const SizedBox.shrink();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutBack,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary,
        borderRadius: BorderRadius.circular(_isExpanded ? 24 : 30),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.secondary.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: _isExpanded // Expanded State
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                     Column(
                       mainAxisSize: MainAxisSize.min,
                       children: [
                         Text(
                          'REST',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSecondary,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                         Text(
                          _formatDuration(state.remaining),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSecondary,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            fontFamily: 'monospace',
                          ),
                        ),
                       ],
                     ),
                    const SizedBox(width: 8),
                    // Play Button
                    IconButton(
                      icon: const Icon(Icons.play_arrow),
                      color: Theme.of(context).colorScheme.onSecondary,
                      tooltip: 'Resume',
                      onPressed: () => ref.read(restTimerProvider.notifier).start(),
                    ),
                    IconButton(
                      icon: const Icon(Icons.stop_circle_outlined),
                      color: Theme.of(context).colorScheme.onSecondary,
                      onPressed: () => ref.read(restTimerProvider.notifier).reset(),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      color: Theme.of(context).colorScheme.onSecondary,
                      onPressed: () => ref.read(restTimerProvider.notifier).close(),
                    ),
                     IconButton(
                      icon: const Icon(Icons.expand_less),
                      color: Theme.of(context).colorScheme.onSecondary,
                      onPressed: () => setState(() => _isExpanded = false),
                    ),
                  ],
                ),
              )
            // Collapsed State (Mini)
            : InkWell(
                onTap: () => setState(() => _isExpanded = true),
                borderRadius: BorderRadius.circular(30),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.timer,
                        color: Theme.of(context).colorScheme.onSecondary,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatDuration(state.remaining),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSecondary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                           fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
