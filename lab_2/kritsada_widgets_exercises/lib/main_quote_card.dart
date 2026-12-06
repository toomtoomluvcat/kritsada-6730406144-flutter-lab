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

import 'package:material_ui/material_ui.dart';

// Run this file with `flutter run -t lib/main_quote_card.dart` for Problem 2.
void main() {
  runApp(const QuoteCard());
}

/// Problem 2: displays a local quote image followed by the author's name.
/// Replace the image or name values in the corresponding widgets below.
/// Author: Kritsada Beapthong
/// Completed: 2026-12-02
class QuoteCard extends StatelessWidget {
  const QuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        // Keep the Material 3 palette and AppBar color based on the same seed.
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
          // Outer padding keeps the image and attribution away from screen edges.
          child: Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Expanded gives the image its area above the author row. The
                // constraint caps its height; BoxFit.contain preserves the full image.
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 500),
                      child: Image.asset(
                        // Register any replacement path under flutter.assets in pubspec.yaml.
                        'assets/images/cat.jpg',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                // The author row uses only its content height so the image above
                // receives the remaining flexible space.
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Keep each name part separate so it can be styled independently.
                    // SizedBox below controls the gap between the two values.
                    // ผมสาบานได้เลยว่าเจ้าเหมียวนี่มีตัวตนอยู่จริง และมันน่ารักมากกกก
                    Text(
                      "Dave",
                      style: TextStyle(
                        color: Colors.pink,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 12),
                    Text(
                      "The Magical Cheese Wizard",
                      style: TextStyle(
                        color: Colors.pink,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
