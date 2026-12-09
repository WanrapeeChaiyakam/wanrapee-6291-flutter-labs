import 'package:flutter/material.dart';
import '../components/pet_card.dart';

// Create a StatelessWidget class named PetsScreen that returns a Scaffold (not MaterialApp)
// Import the card with a relative path: import '../components/pet_card.dart';
// AppBar title: "<Your first name>'s Pets" (e.g., "Manee's Pets")
// Body: Center → Column with 2 Rows; each Row holds 2 PetCards, each wrapped in Expanded
// Column: mainAxisAlignment: MainAxisAlignment.spaceAround. Rows: mainAxisAlignment: MainAxisAlignment.center

class PetsScreen extends StatelessWidget {
  const PetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Wanrapee's Pets"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Expanded(
                  child: Center(
                    child: PetCard(
                      name: 'Bird',
                      imageUrl:
                          'https://ichef.bbci.co.uk/news/976/cpsprodpb/67CF/production/_108857562_mediaitem108857561.jpg',
                        headers: {
                        'User-Agent': 'Mozilla/5.0',
                        },
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: PetCard(
                      name: 'Dog',
                      imageUrl:
                          'https://hips.hearstapps.com/hmg-prod.s3.amazonaws.com/images/dog-puppy-on-garden-royalty-free-image-1586966191.jpg',
                        headers: {
                        'User-Agent': 'Mozilla/5.0',
                        },
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Expanded(
                  child: Center(
                    child: PetCard(
                      name: 'Cat',
                      imageUrl:
                          'https://cdn.pixabay.com/photo/2014/04/13/20/49/cat-323262_960_720.jpg',
                        headers: {
                        'User-Agent': 'Mozilla/5.0',
                        },
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: PetCard(
                      name: 'Rabbit',
                      imageUrl:
                          'https://cdn.pixabay.com/photo/2019/09/19/06/09/peter-rabbit-4488325_1280.jpg',
                        headers: {
                        'User-Agent': 'Mozilla/5.0',
                        },
                    ),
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



