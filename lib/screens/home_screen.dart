import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Love Letters ❤️")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Level ${app.level} • XP ${app.xp}"),
          Text("🔥 Streak: ${app.streak}"),
          const SizedBox(height: 20),
          GestureDetector(
            onPanEnd: (_) => app.addXP(5),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(30),
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10)
                ],
              ),
              child: Text(
                app.currentMessage.isEmpty
                    ? "Swipe or tap to feel the love ❤️"
                    : app.currentMessage,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              app.incrementStreak();
              app.randomMessage();
              app.addXP(10);
            },
            child: const Text("Open Daily Love ❤️"),
          ),
        ],
      ),
    );
  }
}
