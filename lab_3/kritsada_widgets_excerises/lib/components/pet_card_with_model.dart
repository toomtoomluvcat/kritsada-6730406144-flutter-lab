import 'package:flutter/material.dart';
import 'package:lab_3/models/pet_model.dart';

class PetCard extends StatelessWidget {
  final PetModel pet;
  const PetCard({required this.pet,super.key,});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          child: Image.network(
            pet.imageUrl,
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        Container(
          width: 120,
          // padding: EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color:  pet.backgroundColor,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
          ),
          child: Center(
            child: Text(
              "${pet.name}",
              style: TextStyle(color: Colors.white,fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}
