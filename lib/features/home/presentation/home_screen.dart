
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
              
              // Main Content
              Expanded(
                child: Column(
                  children: [
                    // Top Row: Volume and Limit side-by-side
                    Expanded(
                      flex: 4,
                      child: Row(
                        children: [
                          // Volume Card
                          Expanded(
                            child: _buildHomeCard(
                              context,
                              title: 'Volume\nSession',
                              icon: Icons.flash_on,
                              color: Theme.of(context).colorScheme.primaryContainer,
                              iconColor: Colors.black,
                              onTap: () {
                                final activeSession = ref.read(activeSessionStatusProvider);
                                if (activeSession != null) {
                                   context.push('/tracker');
                                } else {
                                   ref.read(trackerProvider.notifier).startNewSession(120);
                                   context.push('/tracker');
                                }
                              },
                              content: Consumer(
                                builder: (context, ref, child) {
                                  final activeSession = ref.watch(activeSessionStatusProvider);
                                  return Text(
                                    activeSession != null ? 'Resume' : 'Start',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black54),
                                  );
                                },
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Limit Card
                          Expanded(
                            child: _buildHomeCard(
                              context,
                              title: 'Limit\nProblems',
                              icon: Icons.terrain,
                              color: Theme.of(context).colorScheme.secondary,
                              iconColor: Colors.black,
                              onTap: () => context.push('/limit'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Bottom Card: Max Hang (Full Width)
                    Expanded(
                      flex: 3,
                      child: _buildHomeCard(
                        context,
                        title: 'Max Hang Session',
                        icon: Icons.fitness_center,
                        color: Colors.orangeAccent,
                        iconColor: Colors.black,
                        onTap: () => context.push('/max_hang'),
                        isWide: true,
                        content: const Text('Strength Protocol', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black54)),
                      ),
                    ),
                  ],
                ),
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
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHomeCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required Color iconColor,
    required VoidCallback onTap,
    bool isWide = false,
    Widget? content,
  }) {
    return Card(
      color: color,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Positioned(
              right: isWide ? -10 : -20,
              bottom: isWide ? -10 : -20,
              child: Icon(
                icon,
                size: isWide ? 160 : 120,
                color: Colors.black.withOpacity(0.1),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                   if (content != null) ...[
                      content,
                      const SizedBox(height: 8),
                   ],
                   Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 20, color: iconColor),
                   ),
                   const SizedBox(height: 12),
                   Text(
                      title,
                      style: TextStyle(
                        fontSize: isWide ? 28 : 22,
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
    );
  }
}
