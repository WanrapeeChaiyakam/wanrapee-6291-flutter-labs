
//Problem3: Styled Container
//วันรพี ไชยคำ
//673040629-1
//Date: 07/12/2026

// ============================================
// AI HELP NOTE
// Used AI? Yes
// Where I got stuck / what I wanted to check:
// I was unsure how to use Container, margin,
// padding, and BoxDecoration correctly.
// I also had problems positioning the author's name.
//
// What I asked the AI:
// I asked for help understanding Container properties
// and adjusting the layout.
//
// What I learned or changed:
// I learned the difference between margin and padding,
// how to use BoxDecoration, Border.all, and
// BorderRadius.circular to style a Container.
// ============================================

import 'package:flutter/material.dart';

void main() {
  runApp(const QuoteContainerCard());
}

class QuoteContainerCard extends StatelessWidget {
  const QuoteContainerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Favorite Quote'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Column(
          children: [
            // Display favorite quote image
            Expanded(
              child: Center(
                child: Image.asset(
                  'assets/images/favorite_quote.jpg',
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // Container to highlight author's name
            Container(
              // Space outside the border
              margin: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),

              // Space inside the border
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.pinkAccent,

                // Add a border
                border: Border.all(
                  color: Colors.black,
                  width: 2.0,
                ),

                // Add rounded corners
                borderRadius: BorderRadius.circular(16),
              ),

              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Wanrapee',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    'Chaiyakam',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            // Add space below the Container
            const SizedBox(height: 200),
          ],
        ),
      ),
    );
  }
}
