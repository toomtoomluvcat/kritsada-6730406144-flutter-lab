import 'package:flutter/material.dart';
import 'screens/pet_screen.dart';

void main() {
  runApp(PetGallery());
}

class PetGallery extends StatelessWidget {
  const PetGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "kritsada's Pets",debugShowCheckedModeBanner: false, home:PetScreen());
  }
}

