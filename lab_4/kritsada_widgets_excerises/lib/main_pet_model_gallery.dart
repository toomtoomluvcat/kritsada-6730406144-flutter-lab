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
//   the model, the card and the screen.
// ============================================
//
// Entry point of the Pet Model Gallery app (Lab 3, Problem 3)
// Run with: flutter run -t lib/main_pet_model_gallery.dart
//
// Author: Kritsada (6730406144)
// Completed: 2026-12-21
// ============================================

import 'package:material_ui/material_ui.dart';

import 'screens/pets_gallery_screen.dart';

void main() {
  runApp(const PetModelGalleryApp());
}

/// Root widget: MaterialApp that shows PetsGalleryScreen directly
/// (the screen already provides its own Scaffold).
class PetModelGalleryApp extends StatelessWidget {
  const PetModelGalleryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // hide the "DEBUG" ribbon
      home: PetsGalleryScreen(),
    );
  }
}
