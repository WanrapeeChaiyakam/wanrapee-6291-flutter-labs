// Lab 4 Problem 1
// วันรพี ไชยคำ
// 673040629-1
// Complete the code : 23/12/2026

import 'package:flutter/material.dart';
import '../models/movie_model.dart';

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
        ),
      ),
      home: const MoviesScreen(),
      debugShowCheckedModeBanner: false,
    ),
  );
}

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  final List<Movie> movies = const [
    Movie(
      title: "The Shawshank",
      year: 1994,
      genre: "Drama",
      director: "Frank Darabont",
      rating: 9.3,
    ),
    Movie(
      title: "Inception",
      year: 2010,
      genre: "Sci-Fi",
      director: "Christopher Nolan",
      rating: 7.8,
    ),
    Movie(
      title: "Disaster Movie",
      year: 2008,
      genre: "Comedy",
      director: "Jason Friedberg",
      rating: 1.9,
    ),
    Movie(
      title: "10 Things I Hate About You",
      year: 1999,
      genre: "Romantic Comedy",
      director: "Gil Junger",
      rating: 7.4,
    ),
  ];

  void _showSnackBar(BuildContext context, double rating) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          rating > 8.0
              ? "This is a highly rated movie!"
              : (rating >= 6.0
                  ? "This is a good movie"
                  : "This movie might need improvement"),
        ),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Dismiss',
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Wanrapee's Movies"),
        foregroundColor: colorScheme.onSurface,
        centerTitle: false,
        titleSpacing: 16,
      ),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];

          final subtitleText =
              "${movie.year} · ${movie.genre} · ${movie.director}";

          final ratingColor = movie.rating >= 7.0
              ? colorScheme.primary
              : colorScheme.onSurfaceVariant;

          return ListTile(
            leading: Icon(
              Icons.movie,
              color: colorScheme.primary,
            ),
            title: Text(
              movie.title,
              style: TextStyle(
                color: colorScheme.primary,
              ),
            ),
            subtitle: Text(
              subtitleText,
              style: TextStyle(
                color: colorScheme.secondary,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.star,
                  color: ratingColor,
                ),
                const SizedBox(width: 4),
                Text(
                  movie.rating.toString(),
                  style: TextStyle(
                    color: ratingColor,
                    fontWeight: movie.rating >= 7.0
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
            onTap: () => _showSnackBar(context, movie.rating),
          );
        },
      ),
    );
  }
}
