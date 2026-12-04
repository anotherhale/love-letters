
import 'package:flutter/material.dart';

class SwipeCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onSwipe;

  const SwipeCard({required this.child, required this.onSwipe, super.key});

  @override
  State<SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwipeCard> {
  Offset position = Offset.zero;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        setState(() => position += details.delta);
      },
      onPanEnd: (_) {
        if (position.dx.abs() > 100) {
          widget.onSwipe();
        }
        setState(() => position = Offset.zero);
      },
      child: Transform.translate(
        offset: position,
        child: widget.child,
      ),
    );
  }
}
