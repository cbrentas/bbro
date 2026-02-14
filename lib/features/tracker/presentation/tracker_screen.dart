
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'providers/tracker_provider.dart';
import 'providers/timer_provider.dart';
import 'providers/rest_timer_provider.dart'; // Import RestTimerProvider
import 'widgets/grade_row.dart';
import 'widgets/timer_widget.dart';
import 'widgets/rest_timer_widget.dart';
import 'widgets/mitbo_overlay.dart'; // Import Overlay

class TrackerScreen extends ConsumerStatefulWidget {
  const TrackerScreen({super.key});

  @override
  ConsumerState<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends ConsumerState<TrackerScreen> {
  final MitboOverlay _mitboOverlay = MitboOverlay();

  @override
  Widget build(BuildContext context) {
    // Listen for Main Timer Finish
    ref.listen(timerProvider, (previous, next) {
      if ((previous == null || !previous.isFinished) && next.isFinished) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            backgroundColor: Theme.of(context).cardColor,
            title: const Text('Session Finished!'),
            content: const Text('Great job! Your session time is up.'),
            actions: [
              FilledButton(
                onPressed: () {
                  ref.read(timerProvider.notifier).resetAck();
                  ref.read(trackerProvider.notifier).finishSession();
                  context.go('/'); // Return to Home
                },
                child: const Text('Stop & Close'),
              ),
            ],
          ),
        );
      }
    });
    
    // Listen for Rest Timer Finish/Stop
    ref.listen(restTimerProvider, (previous, next) {
      // Logic: If it WAS visible/running and now is NOT visible (finished/stopped), show Mitbo
      // Or specifically if `remaining` reached 0. 
      // User said: "Runs out or stops". 
      // simplified: if transition from visible to not visible, OR if isFinished becomes true.
      
      final wasVisible = previous?.isVisible ?? false;
      final isVisible = next.isVisible;
      
      // If simply closed/stopped -> Show Mitbo
      if (wasVisible && !isVisible) {
         _mitboOverlay.show(context);
      }
    });

    final grades = ref.watch(trackerProvider);
    final totalCount = ref.watch(totalCountProvider);
    
    // Dynamic Color Logic: Cycle hue every 7 counts (360 degrees / 7 approx 51)
    final double hue = (180 + (totalCount * 51)) % 360;
    final dynamicColor = HSLColor.fromAHSL(1.0, hue, 1.0, 0.5).toColor();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Volume Day'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        // actions...
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => _showSettingsDialog(context, ref),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/space_bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top + kToolbarHeight),
                
                // Hero Counter Section (Semi-transparent)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.6),
                        Colors.transparent,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'TOTAL PROBLEMS',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.bold,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Animated Color Text
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 500),
                        style: TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.w900,
                          height: 1.0,
                          color: dynamicColor,
                          shadows: [
                            Shadow(
                              color: dynamicColor.withOpacity(0.8),
                              blurRadius: 30,
                            ),
                          ],
                        ),
                        child: Text('$totalCount'),
                      ),
                      const SizedBox(height: 16),
                      const TimerWidget(),
                    ],
                  ),
                ),
                
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 0, bottom: 100),
                    itemCount: grades.length,
                    itemBuilder: (context, index) {
                      return GradeRow(grade: grades[index]);
                    },
                  ),
                ),
              ],
            ),
            
            // Floating Rest Timer
            const Positioned(
              right: 16,
              bottom: 16,
              child: RestTimerWidget(),
            ),
          ],
        ),
      ),
    );
  }

  void _showSettingsDialog(BuildContext context, WidgetRef ref) {
    final gradeController = TextEditingController();
    final timeController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        title: const Text('Session Settings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: gradeController,
              decoration: const InputDecoration(
                labelText: 'Add Grade (e.g. 6)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: timeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Set Timer (Minutes)',
                border: OutlineInputBorder(),
                hintText: 'e.g. 120',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (gradeController.text.isNotEmpty) {
                ref.read(trackerProvider.notifier).addRow(gradeController.text);
              }
              if (timeController.text.isNotEmpty) {
                final mins = int.tryParse(timeController.text);
                if (mins != null) {
                   ref.read(timerProvider.notifier).setDuration(Duration(minutes: mins));
                }
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
