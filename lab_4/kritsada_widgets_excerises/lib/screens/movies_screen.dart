import 'package:material_ui/material_ui.dart';

import '../models/movie_model.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  final List<Movie> movies = const [
    Movie(
      title: "The Shawshank Redemption",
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
      title: "Spirited Away",
      year: 2001,
      genre: "Animation",
      director: "Hayao Miyazaki",
      rating: 8.6,
    ),
  ];

  String _ratingMessage(double rating) {
    if (rating > 8.0) {
      return "This is a highly rated movie!";
    } else if (rating >= 6.0) {
      return "This is a good movie";
    } else {
      return "This movie might need improvement";
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text("Kritsada's Movies")),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          final isHighRating = movie.rating >= 7.0;
          final ratingColor =
              isHighRating ? colorScheme.primary : colorScheme.onSurfaceVariant;

          return ListTile(
            leading: Icon(Icons.movie, color: colorScheme.primary),
            title: Text(
              movie.title,
              style: TextStyle(color: colorScheme.primary),
            ),
            subtitle: Text(
              "${movie.year} · ${movie.genre} · ${movie.director}",
              style: TextStyle(color: colorScheme.secondary),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star, color: ratingColor),
                const SizedBox(width: 4),
                Text(
                  movie.rating.toString(),
                  style: TextStyle(
                    color: ratingColor,
                    fontWeight:
                        isHighRating ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
            onTap: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text(_ratingMessage(movie.rating))),
                );
            },
          );
        },
      ),
    );
  }
}
