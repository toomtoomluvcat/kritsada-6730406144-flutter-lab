// ============================================
// AI HELP NOTE
// Used AI? Yes
// Where I got stuck / what I wanted to check:
// I understand layout ideas from CSS, but Flutter uses different widget syntax
// and component styling, so I wanted to check how to express them in Flutter.
// What I asked the AI:
// Give me Flutter layout practice tasks, explain syntax and styling, and review
// whether the widget code follows common production practices.
// What I learned or changed:
// CSS layout knowledge is useful, but Flutter uses a widget tree and different
// syntax for component styling. Solving AI-generated tasks in pratice helped
// me understand those differences.
// ============================================

import 'package:flutter/material.dart';

void main() {
  runApp(const QuoteCard());
}

/// Displays a quote image and its author's name.
/// Completed: 2026-12-02
class QuoteCard extends StatelessWidget {
  const QuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        appBarTheme: const AppBarTheme(backgroundColor: Colors.amber),
      ),
      title: 'Toom luvcat',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text("My Favorite Quote"),
          backgroundColor: Colors.amber,
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsetsDirectional.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Keep the image above the author row and preserve its aspect ratio.
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 500),
                      child: Image.asset(
                        // Register replacement image paths in pubspec.yaml assets.
                        'assets/images/cat.jpg',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Keep the author name in separate Text widgets; SizedBox controls spacing.
                      // ผมสาบานได้เลยว่าเจ้าเหมียวนี่มีตัวตนอยู่จริง และมันน่ารักมากกกก
                      const Text(
                        "Dave",
                        style: TextStyle(
                          color: Colors.pink,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "The Magical Cheese Wizard",
                        style: TextStyle(
                          color: Colors.pink,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
