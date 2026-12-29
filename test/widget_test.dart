import 'package:flutter_test/flutter_test.dart';
import 'package:cineverse/models/movie.dart';

void main() {
  test('Movie.fromJson parses movie data', () {
    final movie = Movie.fromJson({
      'id': 12,
      'title': 'Example Movie',
      'overview': 'A short overview.',
      'poster_path': '/poster.jpg',
      'release_date': '2026-01-15',
      'vote_average': 7.8,
    });

    expect(movie.id, 12);
    expect(movie.title, 'Example Movie');
    expect(movie.releaseYear, '2026');
    expect(movie.rating, 7.8);
    expect(
      movie.posterUrl,
      'https://image.tmdb.org/t/p/w500/poster.jpg',
    );
  });
}
