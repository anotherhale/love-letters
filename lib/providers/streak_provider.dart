import 'package:flutter/material.dart';
import '../../zi[/lib/services/storage_service.dart';

class StreakProvider extends ChangeNotifier {
  int streak = 0;

  Future<void> load() async {
    streak = await StorageService.getInt("streak");
    notifyListeners();
  }

  Future<void> increment() async {
    streak++;
    await StorageService.saveInt("streak", streak);
    notifyListeners();
  }
}
