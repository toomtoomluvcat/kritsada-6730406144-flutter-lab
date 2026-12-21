// ============================================
// PetCard - reusable card widget (Lab 3, Problem 1)
// Shows a pet image with rounded top corners and a pink name label
// with rounded bottom corners underneath it.
//
// Usage: PetCard('Dog', 'https://example.com/dog.jpg')
//
// Author: Kritsada (6730406144)
// Completed: 2026-12-21
// ============================================

import 'package:material_ui/material_ui.dart';

class PetCard extends StatelessWidget {
  // name and imgUrl are POSITIONAL parameters (no braces around them),
  // so callers pass them in order: PetCard(name, imgUrl).
  // super.key is the only named parameter.
  const PetCard(this.name, this.imgUrl, {super.key});

  /// Text shown in the pink label under the image.
  final String name;

  /// Network URL of the pet image.
  final String imgUrl;

  @override
  Widget build(BuildContext context) {
    // Column stacks the image on top of the label.
    return Column(
      children: [
        // ClipRRect cuts the image so only the TOP corners are rounded.
        // BorderRadius.vertical(top: ...) is used instead of
        // BorderRadius.circular, which would round all four corners.
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: Image.network(
            imgUrl,
            width: 120,
            height: 120,
            fit: BoxFit.cover, // fill the 120x120 box, cropping if needed
            // Some networks (e.g. the KKU firewall) block requests
            // without a browser User-Agent.
            headers: const {'User-Agent': 'Mozilla/5.0'},
          ),
        ),
        // Name label: same width as the image so the card lines up.
        Container(
          width: 120,
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            color: Colors.pinkAccent,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
          ),
          child: Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
