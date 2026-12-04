import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/streak_provider.dart';

class GardenScreen extends StatelessWidget {
  const GardenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final streak = context.watch<StreakProvider>().streak;

    return Scaffold(
      appBar: AppBar(title: const Text("Love Garden 🌱")),
      body: Center(
        child: Icon(Icons.local_florist,
            size: 50 + streak.toDouble(), color: Colors.green),
      ),
    );
  }
}
