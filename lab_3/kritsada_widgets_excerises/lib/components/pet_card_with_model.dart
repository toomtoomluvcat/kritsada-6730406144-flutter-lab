// ============================================
// PetCardWithModel - pet card that takes a PetModel (Lab 3, Problem 3)
// Same layout as PetCard, but all data (name, image, colors) comes
// from one PetModel object instead of separate parameters.
//
// Usage: PetCardWithModel(pet: myPetModel)
//
// Author: Kritsada (6730406144)
// Completed: 2026-12-21
// ============================================

import 'package:material_ui/material_ui.dart';

import '../models/pet_model.dart';

class PetCardWithModel extends StatelessWidget {
  const PetCardWithModel({super.key, required this.pet});

  /// The pet to display. Colors are read from it, not hardcoded.
  final PetModel pet;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Image with rounded top corners (radius 12).
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          child: Image.network(
            pet.imageUrl,
            width: 120,
            height: 120,
            fit: BoxFit.cover,
            headers: const {'User-Agent': 'Mozilla/5.0'},
          ),
        ),
        // Name label below the image; colors come from the model.
        Container(
          width: 120,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: pet.backgroundColor,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(12),
            ),
          ),
          child: Text(
            pet.name,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: pet.textColor,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
