// ============================================
// Entry point of the Pet Gallery app (Lab 3, Problem 1)
// Run with: flutter run -t lib/main_pet_gallery.dart
//
// Author: Kritsada (6730406144)
// Completed: 2026-12-21
// ============================================

import 'package:material_ui/material_ui.dart';

import 'screens/pets_screen.dart';

void main() {
  runApp(const PetGallery());
}

/// Root widget: sets up MaterialApp and shows PetsScreen.
class PetGallery extends StatelessWidget {
  const PetGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Kritsada's Pets",
      debugShowCheckedModeBanner: false, // hide the "DEBUG" ribbon
      home: PetsScreen(),
    );
  }
}
