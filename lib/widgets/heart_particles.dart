
import 'dart:math';
import 'package:flutter/material.dart';

class HeartParticles extends StatefulWidget {
  const HeartParticles({super.key});

  @override
  State<HeartParticles> createState() => _HeartParticlesState();
}

class _HeartParticlesState extends State<HeartParticles>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  final random = Random();

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        return Stack(
          children: List.generate(10, (index) {
            final progress = controller.value;
            return Positioned(
              bottom: progress * 400,
              left: random.nextDouble() * 300,
              child: const Icon(Icons.favorite, color: Colors.pink, size: 16),
            );
          }),
        );
      },
    );
  }
}
