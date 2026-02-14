import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../logic/session_controller.dart';
import '../../../../core/time/timer_logic.dart';

class ActiveSessionScreen extends ConsumerStatefulWidget {
  const ActiveSessionScreen({super.key});

  @override
  ConsumerState<ActiveSessionScreen> createState() => _ActiveSessionScreenState();
}

class _ActiveSessionScreenState extends ConsumerState<ActiveSessionScreen> {
  Timer? _uiTimer;

  @override
  void initState() {
    super.initState();
    // Refresh UI every second for the timer
    _uiTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {});
    });
    
    // Auto-start session if needed or restore
    // Using addPostFrameCallback to avoid build-time state modification
    WidgetsBinding.instance.addPostFrameCallback((_) {
       ref.read(sessionControllerProvider.notifier).restoreLastSession();
    });
  }

  @override
  void dispose() {
    _uiTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sessionState = ref.watch(sessionControllerProvider);

    return Scaffold(
      backgroundColor: Colors.black, // High contrast for gym
      appBar: AppBar(
        title: const Text('Volume Session'),
        backgroundColor: Colors.grey[900],
        leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(), // Allow going back to home
        ),
        actions: [
            IconButton(
                icon: const Icon(Icons.undo),
                onPressed: () => ref.read(sessionControllerProvider.notifier).undoLast(),
            ),
            IconButton(
                icon: const Icon(Icons.stop_circle_outlined, color: Colors.red),
                onPressed: () {
                    ref.read(sessionControllerProvider.notifier).endSession();
                    context.pop(); // Go back home after ending
                },
            )
        ],
      ),
      body: Column(
        children: [
          // 1. Stats Row
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[850],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(label: 'SENDS', value: '${sessionState.totalSends}'),
                _StatItem(label: 'MAX', value: sessionState.maxGrade),
                _StatItem(label: 'V-POINTS', value: '${sessionState.vPoints}'),
              ],
            ),
          ),
          
          // 2. Timer
          Expanded(
            flex: 3,
            child: _RestTimerDisplay(
                isRunning: sessionState.isTimerRunning,
                targetTime: sessionState.timerTargetTime,
            ),
          ),
          
          // 3. Grade Grid
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.count(
                crossAxisCount: 3, // 3 columns for easier reach? Spec asked for Design. 3 is good for V0-V10
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.2,
                children: [
                  for (var i = 0; i <= 10; i++)
                    _GradeButton(
                        grade: 'V$i',
                        onTap: () => ref.read(sessionControllerProvider.notifier).logClimb('V$i'),
                    ),
                    // Add a generic "V?" or hard grades if needed
                    _GradeButton(
                        grade: 'V11+',
                        onTap: () => ref.read(sessionControllerProvider.notifier).logClimb('V11+'),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}

class _RestTimerDisplay extends StatelessWidget {
  final bool isRunning;
  final DateTime? targetTime;

  const _RestTimerDisplay({required this.isRunning, this.targetTime});

  @override
  Widget build(BuildContext context) {
    if (!isRunning || targetTime == null) {
      return const Center(
        child: Text(
          'READY',
          style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.greenAccent),
        ),
      );
    }
    
    // Calculate remaining
    final now = DateTime.now().toUtc();
    // Logic: targetTime - now
    final diff = targetTime!.difference(now);
    
    if (diff.isNegative) {
       return const Center(
        child: Text(
          'READY',
          style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.greenAccent),
        ),
      );
    }
    
    final minutes = diff.inMinutes;
    final seconds = diff.inSeconds % 60;
    final timeStr = '$minutes:${seconds.toString().padLeft(2, '0')}';

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
            const Text('REST', style: TextStyle(color: Colors.grey, fontSize: 16)),
            Text(
                timeStr,
                style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: Colors.white),
            ),
        ],
      ),
    );
  }
}

class _GradeButton extends StatelessWidget {
  final String grade;
  final VoidCallback onTap;

  const _GradeButton({required this.grade, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[700]!),
        ),
        alignment: Alignment.center,
        child: Text(
          grade,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: _getColorForGrade(grade),
          ),
        ),
      ),
    );
  }
  
  Color _getColorForGrade(String grade) {
      // Simple hash or predefined colors
      if (grade == 'V0') return Colors.yellow;
      if (grade == 'V1') return Colors.orange;
      if (grade == 'V2') return Colors.green;
      if (grade == 'V3') return Colors.red;
      if (grade == 'V4') return Colors.blue;
      if (grade == 'V5') return Colors.purple;
      if (grade == 'V6') return Colors.cyan;
      return Colors.white;
  }
}
