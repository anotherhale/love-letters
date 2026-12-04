
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class XPProvider extends ChangeNotifier {
  int xp = 0;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    xp = prefs.getInt("xp") ?? 0;
    notifyListeners();
  }

  Future<void> addXP(int val) async {
    xp += val;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("xp", xp);
    notifyListeners();
  }

  int get level => xp ~/ 100;
}
