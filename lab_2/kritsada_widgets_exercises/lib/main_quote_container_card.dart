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

// Run this file with `flutter run -t lib/main_quote_container_card.dart` for Problem 3.
void main() {
  runApp(const QuoteContainerCard());
}

/// Problem 3: reuses the quote layout and wraps the author row in a styled Container.
/// Adjust the image and author values in their widgets; edit the card appearance
/// in the Container's margin, padding, and decoration below.
/// Author: Kritsada Beapthong
/// Completed: 2026-12-06
class QuoteContainerCard extends StatelessWidget {
  const QuoteContainerCard({super.key});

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
          title: const Text('My Favorite Quote'),
          backgroundColor: Colors.amber,
        ),
        body: Center(
          // Outer padding separates the content from the screen edges.
          child: Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Expanded assigns the space above the author card to the image.
                // The height cap and BoxFit.contain preserve its full aspect ratio.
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
                Expanded(
                  child: Center(
                    // Problem 3 adds a card around the author row. Margin is
                    // outside the border; padding is the space inside the border.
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
                          // Keep each name part separate; SizedBox below controls their gap.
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
