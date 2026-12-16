// วันรพี ไชยคำ
// 673040629-1
// Complete the code : 16/12/2026

import 'package:flutter/material.dart';
import '../components/pet_card_with_model.dart';
import '../models/pet_model.dart';

class PetsGalleryScreen extends StatelessWidget {
  const PetsGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final birdImgURL =
        'https://ichef.bbci.co.uk/news/976/cpsprodpb/67CF/production/_108857562_mediaitem108857561.jpg';
    final dogImgURL =
        'https://hips.hearstapps.com/hmg-prod.s3.amazonaws.com/images/dog-puppy-on-garden-royalty-free-image-1586966191.jpg';
    final catImgURL =
        'https://cdn.pixabay.com/photo/2014/04/13/20/49/cat-323262_960_720.jpg';
    final rabbitImgURL =
        'https://cdn.pixabay.com/photo/2019/09/19/06/09/peter-rabbit-4488325_1280.jpg';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pet Gallery'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: PetCardWithModel(
                  pet: PetModel(name: 'Bird', imageUrl: birdImgURL),
                ),
              ),
              Expanded(
                child: PetCardWithModel(
                  pet: PetModel(
                    name: 'Dog',
                    imageUrl: dogImgURL,
                    backgroundColor: Colors.blueAccent,
                  ),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: PetCardWithModel(
                  pet: PetModel(
                    name: 'Cat',
                    imageUrl: catImgURL,
                    textColor: const Color.fromARGB(255, 130, 240, 255),
                  ),
                ),
              ),
              Expanded(
                child: PetCardWithModel(
                  pet: PetModel(
                    name: 'Rabbit',
                    imageUrl: rabbitImgURL,
                    backgroundColor: Colors.brown,
                    textColor: const Color.fromARGB(255, 255, 235, 20),
                  ),
                ),
              ),
            ],
          ),
          ],
        ),
    );
  }
}