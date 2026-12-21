// ============================================
// PetModel - data model for one pet (Lab 3, Problem 3)
// Groups everything a pet card needs into one object, like a Python
// @dataclass with default values. All fields are final (immutable).
//
// Usage:
//   const PetModel(name: 'Cat', imageUrl: '...', textColor: Colors.black)
//
// Author: Kritsada (6730406144)
// Completed: 2026-12-21
// ============================================

import 'package:material_ui/material_ui.dart';

class PetModel {
  /// Pet name shown in the card label.
  final String name;

  /// Network URL of the pet image.
  final String imageUrl;

  /// Label background color. Default: Colors.pinkAccent.
  final Color backgroundColor;

  /// Label text color. Default: Colors.white.
  final Color textColor;

  // Named parameters (inside { }) so a caller can pass textColor
  // without also passing backgroundColor.
  const PetModel({
    required this.name,
    required this.imageUrl,
    this.backgroundColor = Colors.pinkAccent,
    this.textColor = Colors.white,
  });
}
