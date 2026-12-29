import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class TmdbService {
  TmdbService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const String _apiKey = String.fromEnvironment('TMDB_API_KEY');

  Future<List<Movie>> fetchNowPlaying() async {
    if (_apiKey.isEmpty) {
      throw StateError(
        'TMDB API key is missing. Run with --dart-define=TMDB_API_KEY=YOUR_KEY.',
      );
    }

    final uri = Uri.https(
      'api.themoviedb.org',
      '/3/movie/now_playing',
      {'api_key': _apiKey},
    );
    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('TMDB request failed (${response.statusCode}).');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final results = decoded['results'] as List<dynamic>? ?? const [];
    return results
        .whereType<Map<String, dynamic>>()
        .map(Movie.fromJson)
        .toList();
  }

  void dispose() => _client.close();
}
