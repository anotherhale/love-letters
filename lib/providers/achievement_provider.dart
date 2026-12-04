
import 'package:flutter/material.dart';

class Achievement {
  final String title;
  final int threshold;
  bool unlocked;

  Achievement(this.title, this.threshold, {this.unlocked = false});
}

class AchievementProvider extends ChangeNotifier {
  final List<Achievement> achievements = [
    Achievement("First Spark", 10),
    Achievement("Getting Warmer", 50),
    Achievement("Soulmate", 200),
  ];

  void evaluate(int xp) {
    for (var a in achievements) {
      if (!a.unlocked && xp >= a.threshold) {
        a.unlocked = true;
      }
    }
    notifyListeners();
  }
}
