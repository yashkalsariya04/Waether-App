import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/forecast.dart';
import '../models/weather.dart';
import '../utils/app_constants.dart';

class WeatherApiException implements Exception {
  const WeatherApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class WeatherApiService {
  final http.Client _client;

  WeatherApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<Weather> getCurrentWeatherByCity(String city) async {
    final uri = _buildUri('/weather', {'q': city.trim()});
    final data = await _getJson(uri);
    return Weather.fromJson(data);
  }

  Future<Weather> getCurrentWeatherByLocation({
    required double latitude,
    required double longitude,
  }) async {
    final uri = _buildUri('/weather', {
      'lat': latitude.toString(),
      'lon': longitude.toString(),
    });
    final data = await _getJson(uri);
    return Weather.fromJson(data);
  }

  Future<List<Forecast>> getFiveDayForecastByCity(String city) async {
    final uri = _buildUri('/forecast', {'q': city.trim()});
    final data = await _getJson(uri);
    return _dailyForecasts(data);
  }

  Future<List<Forecast>> getFiveDayForecastByLocation({
    required double latitude,
    required double longitude,
  }) async {
    final uri = _buildUri('/forecast', {
      'lat': latitude.toString(),
      'lon': longitude.toString(),
    });
    final data = await _getJson(uri);
    return _dailyForecasts(data);
  }

  Uri _buildUri(String path, Map<String, String> query) {
    if (!AppConstants.hasApiKey) {
      throw const WeatherApiException(
        'Add your OpenWeatherMap API key with --dart-define=OPENWEATHER_API_KEY=your_key.',
      );
    }

    return Uri.parse('${AppConstants.baseUrl}$path').replace(
      queryParameters: {
        ...query,
        'appid': AppConstants.apiKey,
        'units': 'metric',
      },
    );
  }

  Future<Map<String, dynamic>> _getJson(Uri uri) async {
    try {
      final response = await _client.get(uri).timeout(const Duration(seconds: 15));
      final body = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return body;
      }

      throw WeatherApiException(
        body['message'] as String? ?? 'Unable to load weather data.',
      );
    } on SocketException {
      throw const WeatherApiException('No internet connection. Please try again.');
    } on TimeoutException {
      throw const WeatherApiException('The weather service timed out. Please try again.');
    } on http.ClientException {
      throw const WeatherApiException('Network error. Please try again.');
    } on FormatException {
      throw const WeatherApiException('Unexpected weather response.');
    }
  }

  List<Forecast> _dailyForecasts(Map<String, dynamic> data) {
    final list = data['list'] as List<dynamic>? ?? [];
    final forecasts = list
        .map((item) => Forecast.fromJson(item as Map<String, dynamic>))
        .toList();

    // OpenWeatherMap returns 3-hour entries. Pick the midday item for each day
    // so the 5-day view is stable and easy to scan.
    final Map<String, Forecast> byDate = {};
    for (final forecast in forecasts) {
      final key = forecast.dateTime.toIso8601String().substring(0, 10);
      final existing = byDate[key];
      if (existing == null ||
          (forecast.dateTime.hour - 12).abs() <
              (existing.dateTime.hour - 12).abs()) {
        byDate[key] = forecast;
      }
    }

    return byDate.values.take(5).toList();
  }
}
