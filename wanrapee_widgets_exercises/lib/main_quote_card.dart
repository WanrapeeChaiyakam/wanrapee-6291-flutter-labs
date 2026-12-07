// Problem 2 (Homework): Quote Card with Image
// วันรพี ไชยคำ
// 673040629-1


// ============================================
// AI HELP NOTE
// Used AI? Yes
// Where I got stuck / what I wanted to check:
// I wanted to understand the widget layout and
// how to display the quote image and author's name.
//
// What I asked the AI:
// I asked for help checking the widget structure
// and fixing problems in my code.
//
// What I learned or changed:
// I learned how to use Column, Row, Image.asset,
// and Text to create a quote card layout.
// ============================================

import 'package:flutter/material.dart';

void main() {
  runApp(const QuoteCard());
}

class QuoteCard extends StatelessWidget {
  const QuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Favorite Quote',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('My Favorite Quote')),
        body: Padding(
          padding: const EdgeInsets.all(24),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 500),
                    child: Image.asset(
                      'assets/images/favorite_quote.jpg',
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 200),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Taylor',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.deepPurple,
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(
                        'Swift',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ),
      ),
    );
  }
}
