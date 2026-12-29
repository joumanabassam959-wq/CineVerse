class Movie {
  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.releaseDate,
    required this.rating,
  });

  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String releaseDate;
  final double rating;

  factory Movie.fromJson(Map<String, dynamic> json) => Movie(
        id: (json['id'] as num?)?.toInt() ?? 0,
        title: json['title'] as String? ?? 'Untitled',
        overview: json['overview'] as String? ?? '',
        posterPath: json['poster_path'] as String?,
        releaseDate: json['release_date'] as String? ?? '',
        rating: (json['vote_average'] as num?)?.toDouble() ?? 0,
      );

  String get releaseYear =>
      releaseDate.length >= 4 ? releaseDate.substring(0, 4) : '—';

  String? get posterUrl =>
      posterPath == null ? null : 'https://image.tmdb.org/t/p/w500$posterPath';
}
