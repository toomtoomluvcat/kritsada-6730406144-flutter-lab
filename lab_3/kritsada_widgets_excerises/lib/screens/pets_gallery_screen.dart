// ============================================
// PetsGalleryScreen - gallery screen using PetModel (Lab 3, Problem 3)
// Shows four PetCardWithModel widgets in a 2x2 grid. Each PetModel
// passes a different set of optional arguments to show how the
// default colors work.
// Returns a Scaffold (not MaterialApp).
//
// Author: Kritsada (6730406144)
// Completed: 2026-12-21
// ============================================

import 'package:material_ui/material_ui.dart';

import '../components/pet_card_with_model.dart';
import '../models/pet_model.dart';

class PetsGalleryScreen extends StatelessWidget {
  const PetsGalleryScreen({super.key});

  // The four pets. Each one uses a different combination of the
  // optional named parameters:
  static const List<PetModel> petList = [
    // 1) name + imageUrl only -> both default colors
    //    (pinkAccent background, white text)
    PetModel(
      name: 'cat',
      imageUrl:
          'https://i.pinimg.com/1200x/d3/88/3f/d3883f79881025a084ed14b4153149ef.jpg',
    ),
    // 2) custom backgroundColor, default textColor
    PetModel(
      name: 'dog',
      imageUrl:
          'https://i.pinimg.com/736x/c1/d2/d2/c1d2d21bc63b0268b5276eed6f892b5b.jpg',
      backgroundColor: Colors.black87,
    ),
    // 3) custom textColor only, default backgroundColor
    PetModel(
      name: 'bird',
      imageUrl:
          'https://i.pinimg.com/736x/58/8b/18/588b18427aee5b7deee302ce4b75c7b2.jpg',
      textColor: Colors.black87,
    ),
    // 4) both colors customized
    PetModel(
      name: 'duck',
      imageUrl:
          'https://i.pinimg.com/736x/b7/24/3b/b7243b134320552bf31b25d4bf4ab5f1.jpg',
      backgroundColor: Colors.amber,
      textColor: Colors.red,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pet Gallery')),
      body: Column(
        children: [
          // Row 1: Expanded makes both cards share the width equally.
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(child: PetCardWithModel(pet: petList[0])),
              Expanded(child: PetCardWithModel(pet: petList[1])),
            ],
          ),
          // Space between the two rows.
          const SizedBox(height: 20),
          // Row 2
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(child: PetCardWithModel(pet: petList[2])),
              Expanded(child: PetCardWithModel(pet: petList[3])),
            ],
          ),
        ],
      ),
    );
  }
}
