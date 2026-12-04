
import 'dart:math';
import 'package:flutter/material.dart';

class SurpriseProvider extends ChangeNotifier {
  final List<String> messages = [
    "You are my everything ❤️",
    "I love your smile 😊",
    "You make life magical ✨",
  ];

  String current = "";

  void generate() {
    current = messages[Random().nextInt(messages.length)];
    notifyListeners();
  }
}
