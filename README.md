# Premium Weather

A modern Flutter weather app for Android using OpenWeatherMap, Provider, GPS location, search, pull-to-refresh, dark mode, and a responsive premium UI. The project targets the current stable Flutter line, Flutter 3.44, with Dart 3.8+ constraints.

## Add Your OpenWeatherMap API Key

1. Create a free API key at [OpenWeatherMap](https://openweathermap.org/api).
2. Run the app with:

```bash
flutter run --dart-define=OPENWEATHER_API_KEY=your_api_key_here
```

The app reads the key from `String.fromEnvironment('OPENWEATHER_API_KEY')`, so no secret is committed to source code.

## Run The Project

```bash
flutter pub get
flutter run --dart-define=OPENWEATHER_API_KEY=your_api_key_here
```

## Android Permissions

The app requires these permissions in `android/app/src/main/AndroidManifest.xml`:

- `android.permission.INTERNET`
- `android.permission.ACCESS_FINE_LOCATION`
- `android.permission.ACCESS_COARSE_LOCATION`

Location permission is requested at runtime through `geolocator`.
