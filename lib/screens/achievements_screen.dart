import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/achievement_provider.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final achievements = context.watch<AchievementProvider>().achievements;

    return Scaffold(
      appBar: AppBar(title: const Text("Achievements ⭐")),
      body: ListView(
        children: achievements
            .map((a) => ListTile(
                  title: Text(a.title),
                  trailing: Icon(a.unlocked ? Icons.lock_open : Icons.lock),
                ))
            .toList(),
      ),
    );
  }
}
