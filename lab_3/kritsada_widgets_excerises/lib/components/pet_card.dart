import 'package:flutter/material.dart';

class PetCard extends StatelessWidget {
  const PetCard({super.key, required this.name, required this.imageUrl});
  final String name;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          child: Image.network(
            imageUrl,
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        Container(
          width: 120,
          // padding: EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color:  Colors.pink[200],
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
          ),
          child: Center(
            child: Text(
              "${name}",
              style: TextStyle(color: Colors.white,fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}
