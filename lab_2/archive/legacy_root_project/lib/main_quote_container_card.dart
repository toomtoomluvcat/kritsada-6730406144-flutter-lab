// ============================================
// AI HELP NOTE
// Used AI? Yes
// Where I got stuck / what I wanted to check:
// I wanted to understand how Container, margin, padding, and BoxDecoration
// combine in Flutter, since its styling syntax differs from CSS.
// What I asked the AI:
// Help me build and review the Container widget, explain its syntax, and check
// whether the widget styling follows common production practices.
// What I learned or changed:
// CSS layout knowledge is useful, but Flutter uses a widget tree and different
// syntax for component styling. Solving AI-generated tasks in pratice helped
// me understand those differences.
// ============================================

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const QuoteContainerCard());
}

/// Displays a quote image and author inside a styled card.
/// Completed: 2026-12-06
class QuoteContainerCard extends StatelessWidget {
  const QuoteContainerCard({super.key});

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
          title: const Text('My Favorite Quote'),
          backgroundColor: Colors.amber,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Keep the image above the author card and preserve its aspect ratio.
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
                  child: Center(
                    // Problem 3 styles the author row in this Container.
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 4,
                      ),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.pink[200],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.pink, width: 2),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Keep the author name in separate Text widgets; SizedBox controls spacing.
                          // ผมสาบานได้เลยว่าเจ้าเหมียวนี่มีตัวตนอยู่จริง และมันน่ารักมากกกก
                          Text(
                            'Dave',
                            style: TextStyle(
                              color: Colors.pink,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 12),
                          Text(
                            'The Magical Cheese Wizard',
                            style: TextStyle(
                              color: Colors.pink,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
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
