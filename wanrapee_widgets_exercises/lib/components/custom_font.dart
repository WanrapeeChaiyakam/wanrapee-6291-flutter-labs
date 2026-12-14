import 'package:flutter/material.dart';

class CustomFont extends StatelessWidget {
  const CustomFont({
    super.key,
    required this.fontFamily,
    required this.fontWeight,
    required this.fontSize,
  });

  final String fontFamily;
  final FontWeight fontWeight;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      'วันรพี ไชยคำ',
      style: TextStyle(
        decoration: TextDecoration.none,
        fontFamily: fontFamily,
        fontWeight: fontWeight,
        fontSize: 24,
        color: Colors.black,
      ),
    );
  }
}
