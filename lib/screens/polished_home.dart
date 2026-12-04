
import 'package:flutter/material.dart';
import '../widgets/swipe_card.dart';
import '../widgets/heart_particles.dart';
import '../utils/haptics.dart';

class PolishedHome extends StatelessWidget {
  const PolishedHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const HeartParticles(),

          Center(
            child: SwipeCard(
              onSwipe: () {
                Haptics.light();
              },
              child: Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 10)
                  ],
                ),
                child: const Text("Swipe love ❤️"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
