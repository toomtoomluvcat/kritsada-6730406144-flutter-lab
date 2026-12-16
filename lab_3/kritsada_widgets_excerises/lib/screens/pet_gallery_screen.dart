import 'package:flutter/material.dart';
import 'package:lab_3/models/pet_model.dart';

import '../components/pet_card_with_model.dart';

class PetScreen extends StatelessWidget {
  const PetScreen({super.key});

  static const List<PetModel> petList = [
    PetModel(
      name: "cat",
      imageUrl: "https://i.pinimg.com/1200x/d3/88/3f/d3883f79881025a084ed14b4153149ef.jpg",
    ),
    PetModel(
      name: "dog",
      imageUrl: "https://i.pinimg.com/736x/c1/d2/d2/c1d2d21bc63b0268b5276eed6f892b5b.jpg",
      backgroundColor: Colors.black87,
    ),
    PetModel(
      name: "bird",
      imageUrl: "https://i.pinimg.com/736x/58/8b/18/588b18427aee5b7deee302ce4b75c7b2.jpg",
      textColor: Colors.black87,
    ),
    PetModel(
      name: "duck",
      imageUrl: "https://i.pinimg.com/736x/b7/24/3b/b7243b134320552bf31b25d4bf4ab5f1.jpg",
      backgroundColor: Colors.amber,
      textColor: Colors.red,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("kritsada's Pets"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              Expanded(
                child: PetCard(pet: petList[0]),
              ),
              Expanded(
                child: PetCard(pet: petList[1]),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: PetCard(pet: petList[2]),
              ),
              Expanded(
                child: PetCard(pet: petList[3]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
