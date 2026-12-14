//Problem2 (Homework): Custom Font Display
import 'package:flutter/material.dart';
import 'components/custom_font.dart';

void main(){
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child:DecoratedBox(
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 120, 192, 226),
              borderRadius: BorderRadius.all(Radius.circular(12.0)),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: CustomFont(
                fontFamily: 'Prompt',
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),
        ),
      )
    );
  }
}