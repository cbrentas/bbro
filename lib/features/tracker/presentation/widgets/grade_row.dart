
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/grade_count.dart';
import '../providers/tracker_provider.dart';

class GradeRow extends ConsumerWidget {
  final GradeCount grade;

  const GradeRow({super.key, required this.grade});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.1),
            Colors.white.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Grade Label Circle
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 2,
                  )
                ]
              ),
              child: Center(
                child: Text(
                  grade.label,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const Spacer(),
            
            // Interaction Area
            Row(
              children: [
                _CircleButton(
                  icon: Icons.remove,
                  color: Colors.white.withOpacity(0.1), 
                  onTap: () => ref.read(trackerProvider.notifier).decrement(grade.id),
                ),
                 const SizedBox(width: 20),
                SizedBox(
                  width: 40,
                  child: Text(
                    '${grade.count}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [Shadow(color: Colors.white54, blurRadius: 8)]
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                _CircleButton(
                  icon: Icons.add,
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.8), // Vibrant but blended
                  iconColor: Colors.black,
                  onTap: () => ref.read(trackerProvider.notifier).increment(grade.id),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color? iconColor;
  final VoidCallback onTap;

  const _CircleButton({
    required this.icon,
    required this.color,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          child: Icon(icon, color: iconColor ?? Colors.white),
        ),
      ),
    );
  }
}
