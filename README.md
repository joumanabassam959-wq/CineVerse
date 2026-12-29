# CineVerse

Flutter movie discovery app using The Movie Database (TMDB) API.

## Features

- Displays movies currently playing in theaters.
- Shows movie posters, titles, release years, and ratings.
- Opens a details sheet with the movie overview.
- Includes loading, empty, error, retry, and pull-to-refresh states.

## Requirements

- Flutter SDK with Dart 3.3 or newer
- A personal TMDB API key

## Run

```bash
flutter pub get
flutter run --dart-define=TMDB_API_KEY=YOUR_TMDB_API_KEY
```

Replace `YOUR_TMDB_API_KEY` with your own key from TMDB. Do not commit private API keys to GitHub.

## Test

```bash
flutter test
```

## Android setup

If platform folders are not present yet, run `flutter create .` from the project root before opening the project in Android Studio. Ensure the Android manifest has internet permission:

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

## Project structure

- `lib/main.dart` — app entry point and theme
- `lib/models/movie.dart` — movie model and JSON parsing
- `lib/services/tmdb_service.dart` — TMDB API integration
- `lib/screens/home_screen.dart` — home screen and UI states
- `lib/widgets/movie_card.dart` — reusable movie card
- `test/widget_test.dart` — movie model test

## API

Now Playing endpoint: `https://api.themoviedb.org/3/movie/now_playing`

Poster images use TMDB's image service.

This is an educational university project for Professional Training. It is not an official TMDB product.
