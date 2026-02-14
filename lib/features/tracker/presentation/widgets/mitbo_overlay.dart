
import 'package:flutter/material.dart';

class MitboOverlay {
  OverlayEntry? _entry;

  void show(BuildContext context) {
    _entry?.remove();
    _entry = null;

    final overlay = Overlay.of(context);
    
    _entry = OverlayEntry(
      builder: (context) => _MitboAnimation(
        onComplete: () {
          _entry?.remove();
          _entry = null;
        },
      ),
    );

    overlay.insert(_entry!);
  }
}

class _MitboAnimation extends StatefulWidget {
  final VoidCallback onComplete;

  const _MitboAnimation({required this.onComplete});

  @override
  State<_MitboAnimation> createState() => _MitboAnimationState();
}

class _MitboAnimationState extends State<_MitboAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000), // Total 5 secs
    );

    // Sequence: In (0-1s) -> Stay (1-4s) -> Out (4-5s)
    
    // Using a more complex implementation might be overkill, let's just use simple translation
    _startSequence();
  }
  
  void _startSequence() async {
     await _controller.forward();
     widget.onComplete();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
         final time = _controller.value;
         
         double offsetX = 200; // Off screen right
         double opacity = 0;
         
         // 0.0 - 0.1 (0 - 500ms): Slide In
         if (time < 0.1) {
            final t = time / 0.1;
            offsetX = 200 * (1 - t);
            opacity = t;
         } 
         // 0.1 - 0.8 (500ms - 4000ms): Float/Hover
         else if (time < 0.8) {
            offsetX = 0;
             // Add subtle hover bobbing
            offsetX += (time * 100).toInt() % 2 == 0 ? 0 : 5;
            opacity = 1;
         }
         // 0.8 - 1.0 (4000ms - 5000ms): Slide Out
         else {
             final t = (time - 0.8) / 0.2;
             offsetX = 300 * t; // Slide out further right
             opacity = 1 - t;
         }
         
         return Positioned(
           right: 20 - offsetX, // 20px margin from right
           top: 200,
           child: Opacity(
             opacity: opacity,
             child: const _MitboHead(),
           ),
         );
      },
    );
  }
}

class _MitboHead extends StatelessWidget {
  const _MitboHead();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
            blurRadius: 20,
          )
        ],
        image: const DecorationImage(
           image: AssetImage('assets/images/mitbo.jpg'),
           fit: BoxFit.cover,
        )
      ),
    );
  }
}
