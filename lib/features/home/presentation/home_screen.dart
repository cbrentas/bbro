
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../tracker/presentation/providers/tracker_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
               Text(
                'Welcome Back,',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white70,
                ),
              ),
              Text(
                'Let\'s Crush It!',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                   fontWeight: FontWeight.w900,
                   color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 60),
              
              // Action Cards Row
              Expanded(
                child: Column(
                  children: [
                    // Volume Session Card
                    Expanded(
                      child: Card(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {
                            final activeSession = ref.read(activeSessionStatusProvider);
                            if (activeSession != null) {
                               context.push('/tracker');
                            } else {
                               ref.read(trackerProvider.notifier).startNewSession(120);
                               context.push('/tracker');
                            }
                          },
                                child: Stack(
                                  children: [
                                    Positioned(
                                      right: -20,
                                      bottom: -20,
                                      child: Icon(
                                        Icons.fitness_center,
                                        size: 140,
                                        color: Colors.black.withOpacity(0.1),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(24.0),
                                      child: Consumer(
                                        builder: (context, ref, child) {
                                          final activeSession = ref.watch(activeSessionStatusProvider);
                                          final isResuming = activeSession != null;
                                          
                                          return Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.all(8),
                                                decoration: BoxDecoration(
                                                  color: Colors.black.withOpacity(0.1),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(
                                                  isResuming ? Icons.play_circle_fill : Icons.play_arrow, 
                                                  size: 24, 
                                                  color: Colors.black
                                                ),
                                              ),
                                              const SizedBox(height: 12),
                                              Text(
                                                isResuming ? 'ResumeSession' : 'Start New\nVolume Session',
                                                style: const TextStyle(
                                                  fontSize: 24,
                                                  fontWeight: FontWeight.w900,
                                                  height: 1.1,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Limit Problems Card
                          Expanded(
                            child: Card(
                              color: Theme.of(context).colorScheme.secondary,
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () {
                                  // Navigate to Limit Problems
                                  context.push('/limit');
                                },
                                child: Stack(
                                  children: [
                                    Positioned(
                                      right: -20,
                                      bottom: -20,
                                      child: Icon(
                                        Icons.terrain,
                                        size: 140,
                                        color: Colors.black.withOpacity(0.1),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(24.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: Colors.black.withOpacity(0.1),
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.timer, 
                                              size: 24, 
                                              color: Colors.black
                                            ),
                                          ),
                                    const SizedBox(height: 12),
                                    const Text(
                                      'Limit Problems\nTracking',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w900,
                                        height: 1.1,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // NEW: Volume Session V2 Button
              ElevatedButton.icon(
                onPressed: () => context.push('/volume'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.flash_on),
                label: const Text('Start Volume Session (V2)'),
              ),
              const SizedBox(height: 16),
              // NEW: Max Hang Session Button
              ElevatedButton.icon(
                onPressed: () => context.push('/max_hang'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  foregroundColor: Colors.black,
                ),
                icon: const Icon(Icons.timer),
                label: const Text('Start Max Hang Session'),
              ),
              const SizedBox(height: 16),
              // History Button
              Center(
                 child: TextButton.icon(
                   onPressed: () => context.push('/history'),
                   icon: const Icon(Icons.history, color: Colors.white70),
                   label: const Text('View Past Sessions', style: TextStyle(color: Colors.white70)),
                 ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
