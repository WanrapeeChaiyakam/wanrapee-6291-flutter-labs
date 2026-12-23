// Lab 4 Problem 1
// วันรพี ไชยคำ
// 673040629-1
// Complete the code : 23/12/2026

import 'package:flutter/material.dart';
import 'package:wanrapee_widgets_exercises/models/movie_model.dart';
import 'package:wanrapee_widgets_exercises/screens/movies_screen.dart';

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: Brightness.dark),
      ),
      themeMode: ThemeMode.system,
      home: const MoviesScreen(),
      debugShowCheckedModeBanner: false,
    ),
  );
}