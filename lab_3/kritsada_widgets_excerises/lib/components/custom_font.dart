// ============================================
// CustomFont - reusable text widget (Lab 3, Problem 2)
// Displays text on a rounded, colored background with configurable
// font family, size and weight.
//
// Usage:
//   CustomFont(text: 'Hello', fontFamily: 'Sarabun', fontSize: 32,
//              fontWeight: FontWeight.w700)
//
// Author: Kritsada (6730406144)
// Completed: 2026-12-21
// ============================================

import 'package:material_ui/material_ui.dart';

class CustomFont extends StatelessWidget {
  const CustomFont({
    super.key,
    required this.text, // required named parameter
    this.fontFamily, // optional, nullable, no default
    this.fontSize = 24.0, // optional, default 24.0
    this.fontWeight = FontWeight.normal, // optional, default normal
  });

  /// The text to display.
  final String text;

  /// Font family name. Must match the `family:` value in pubspec.yaml,
  /// otherwise Flutter silently falls back to the default font.
  /// When null, the app's default font is used.
  final String? fontFamily;

  /// Font size in logical pixels.
  final double fontSize;

  /// Font weight, e.g. FontWeight.w700 for bold.
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    // Container gives margin (outside), padding (inside) and decoration.
    // Note: the background color goes inside BoxDecoration; using
    // Container.color together with decoration causes an error.
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.pink[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: fontFamily,
          fontSize: fontSize,
          fontWeight: fontWeight,
          // Dark text contrasts well with the light pink background.
          color: Colors.black87,
        ),
      ),
    );
  }
}
