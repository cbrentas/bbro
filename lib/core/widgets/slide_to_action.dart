import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';

class SlideToAction extends StatefulWidget {
  final String label;
  final Color baseColor;
  final double width;
  final VoidCallback onSlideComplete;

  const SlideToAction({
    super.key,
    required this.label,
    required this.baseColor,
    required this.width,
    required this.onSlideComplete,
  });

  @override
  State<SlideToAction> createState() => _SlideToActionState();
}

class _SlideToActionState extends State<SlideToAction> {
  double _dragValue = 0.0;
  final double _height = 56.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: _height,
      decoration: BoxDecoration(
        color: widget.baseColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(_height / 2),
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              widget.label,
              style: TextStyle(
                color: widget.baseColor,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              final maxDrag = constraints.maxWidth - _height;
              
              return Positioned(
                left: _dragValue * maxDrag,
                top: 0,
                bottom: 0,
                child: GestureDetector(
                  onHorizontalDragUpdate: (details) {
                    setState(() {
                      _dragValue = (_dragValue + details.primaryDelta! / maxDrag).clamp(0.0, 1.0);
                    });
                  },
                  onHorizontalDragEnd: (details) async {
                    if (_dragValue > 0.9) {
                       // Complete
                       if (await Vibration.hasVibrator() ?? false) {
                         Vibration.vibrate();
                       }
                       widget.onSlideComplete();
                    } else {
                      // Reset
                      setState(() {
                        _dragValue = 0.0;
                      });
                    }
                  },
                  child: Container(
                    width: _height,
                    height: _height,
                    decoration: BoxDecoration(
                      color: widget.baseColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 4,
                          offset: const Offset(2, 2),
                        )
                      ],
                    ),
                    child: const Icon(
                      Icons.chevron_right,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
