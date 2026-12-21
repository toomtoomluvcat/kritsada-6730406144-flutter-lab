// ============================================
// PetsScreen - main screen of the Pet Gallery app (Lab 3, Problem 1)
// Shows four PetCard widgets in a 2x2 grid built from Rows in a Column.
// Returns a Scaffold (not MaterialApp); the MaterialApp lives in
// main_pet_gallery.dart.
//
// Author: Kritsada (6730406144)
// Completed: 2026-12-21
// ============================================

import 'package:material_ui/material_ui.dart';

// Relative import: from lib/screens/ go up one level, then into components/.
import '../components/pet_card.dart';

class PetsScreen extends StatelessWidget {
  const PetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kritsada's Pets")),
      body: const Center(
        // spaceAround spreads the two rows evenly down the screen.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Row 1. Each card is wrapped in Expanded so both cards
            // share the row width equally.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: PetCard(
                    'Cat(Jonas)',
                    'https://i.pinimg.com/736x/e0/87/b0/e087b068242d856ecea3ff7fbaf548ee.jpg',
                  ),
                ),
                Expanded(
                  child: PetCard(
                    'Cat(Dyadia)',
                    'https://i.pinimg.com/736x/ac/3c/41/ac3c41db27609fd54639a85bfcba9e12.jpg',
                  ),
                ),
              ],
            ),
            // Row 2
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: PetCard(
                    'Cat(Doria)',
                    'https://i.pinimg.com/736x/b5/fd/b2/b5fdb213ab2ffbe918b7198182a32e9b.jpg',
                  ),
                ),
                Expanded(
                  child: PetCard(
                    'Cat(Desy)',
                    'https://i.pinimg.com/736x/56/3e/3c/563e3cc191048f954f97383bf5066b6c.jpg',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
