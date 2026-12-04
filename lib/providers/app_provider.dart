
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppProvider extends ChangeNotifier {
  int xp = 0;
  int streak = 0;
  List<String> messages = [];
  String currentMessage = "";

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    xp = prefs.getInt("xp") ?? 0;
    streak = prefs.getInt("streak") ?? 0;

    final jsonStr = await rootBundle.loadString("assets/data/messages.json");
    messages = List<String>.from(json.decode(jsonStr));

    notifyListeners();
  }

  Future<void> addXP(int val) async {
    xp += val;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("xp", xp);
    notifyListeners();
  }

  Future<void> incrementStreak() async {
    streak++;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("streak", streak);
    notifyListeners();
  }

  void randomMessage() {
    messages.shuffle();
    currentMessage = messages.first;
    notifyListeners();
  }

  int get level => xp ~/ 100;
}
