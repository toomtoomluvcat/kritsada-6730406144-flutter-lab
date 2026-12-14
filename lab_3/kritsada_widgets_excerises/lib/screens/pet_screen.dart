import 'package:flutter/material.dart';

import '../components/pet_card.dart';

class PetScreen extends StatelessWidget {
  const PetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("kritsada's Pets")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: PetCard(name: "Cat(Jonas)", imageUrl: "https://i.pinimg.com/736x/e0/87/b0/e087b068242d856ecea3ff7fbaf548ee.jpg"),
              ),
              Expanded(
                child: PetCard(name: "Cat(Dyadia)", imageUrl: "https://i.pinimg.com/736x/ac/3c/41/ac3c41db27609fd54639a85bfcba9e12.jpg"),
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child:PetCard(name: 'Cat(doria)', imageUrl: "https://i.pinimg.com/736x/b5/fd/b2/b5fdb213ab2ffbe918b7198182a32e9b.jpg"),
),              Expanded(child:PetCard(name: "Cat(desy)", imageUrl: "https://i.pinimg.com/736x/56/3e/3c/563e3cc191048f954f97383bf5066b6c.jpg"),
),            ],
          ),
        ],
      ),
    );
  }
}
