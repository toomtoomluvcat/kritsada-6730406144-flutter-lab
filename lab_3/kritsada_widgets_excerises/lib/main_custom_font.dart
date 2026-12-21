// ============================================
// AI HELP NOTE
// Used AI? Yes
// Where I got stuck / what I wanted to check:
//   Parts of the Dart/Flutter syntax that I did not understand.
// What I asked the AI:
//   - To explain the syntax I did not understand.
//   - To make up questions for me so I could test myself and answer them.
//   - If I still could not answer, to give me a small component exercise
//     so I could practice by writing it myself.
//   - To write comments in the code so other people can continue the work.
// What I learned or changed:
//   I understood the syntax by answering the AI's questions and writing the
//   practice components myself. The code now has comments that explain
//   each widget and parameter.
// ============================================
//
// Entry point of the Custom Font app (Lab 3, Problem 2)
// Shows my full name in Thai using the Sarabun font registered in
// pubspec.yaml (font files are in fonts/ at the project root).
// Run with: flutter run -t lib/main_custom_font.dart
//
// Author: Kritsada (6730406144)
// Completed: 2026-12-21
// ============================================

import 'package:material_ui/material_ui.dart';

// Relative import of the reusable text widget.
import 'components/custom_font.dart';

void main() {
  runApp(const CustomFontApp());
}

/// Root widget: MaterialApp + Scaffold with CustomFont in the center.
class CustomFontApp extends StatelessWidget {
  const CustomFontApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // hide the "DEBUG" ribbon
      home: Scaffold(
        backgroundColor: Colors.pink[50], // screen background color
        appBar: AppBar(title: const Text('Custom Font')),
        body: const Center(
          child: CustomFont(
            text: 'กฤษฎา แบบทอง',
            fontFamily: 'Sarabun', // same as `family:` in pubspec.yaml
            fontSize: 32,
            fontWeight: FontWeight.w700, // matches Sarabun-Bold (weight 700)
          ),
        ),
      ),
    );
  }
}
