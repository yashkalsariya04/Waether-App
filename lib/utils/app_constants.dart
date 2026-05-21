class AppConstants {
  static const String apiKey = String.fromEnvironment('OPENWEATHER_API_KEY');
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String iconBaseUrl = 'https://openweathermap.org/img/wn';
  static const String defaultCity = 'London';

  static bool get hasApiKey => apiKey.trim().isNotEmpty;
}
