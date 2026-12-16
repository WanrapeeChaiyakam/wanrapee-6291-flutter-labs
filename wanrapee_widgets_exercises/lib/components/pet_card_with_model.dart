// วันรพี ไชยคำ
// 673040629-1
// Complete the code : 16/12/2026

import 'package:flutter/material.dart';
import '../models/pet_model.dart';

class PetCardWithModel extends StatelessWidget{
  const PetCardWithModel({
    super.key,
    required this.pet,
  });

  final PetModel pet;

  @override
  Widget build(BuildContext context){
    return Column(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          child: Image.network(
            pet.imageUrl,
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        Container(
          width: 120,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: pet.backgroundColor,
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
          ),
          child: Text(
            pet.name,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: pet.textColor,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ]);
  }

}