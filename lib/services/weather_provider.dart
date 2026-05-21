import 'package:flutter/foundation.dart';

import '../models/forecast.dart';
import '../models/weather.dart';
import '../utils/app_constants.dart';
import 'location_service.dart';
import 'weather_api_service.dart';

class WeatherProvider extends ChangeNotifier {
  WeatherProvider({
    WeatherApiService? weatherApiService,
    LocationService? locationService,
  })  : _weatherApiService = weatherApiService ?? WeatherApiService(),
        _locationService = locationService ?? LocationService();

  final WeatherApiService _weatherApiService;
  final LocationService _locationService;

  Weather? _currentWeather;
  List<Forecast> _forecast = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _activeCity = AppConstants.defaultCity;

  Weather? get currentWeather => _currentWeather;
  List<Forecast> get forecast => List.unmodifiable(_forecast);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get activeCity => _activeCity;

  Future<void> loadDefaultWeather() => searchCity(_activeCity);

  Future<void> refresh() async {
    final city = _currentWeather?.cityName ?? _activeCity;
    await searchCity(city, showLoader: false);
  }

  Future<void> searchCity(String city, {bool showLoader = true}) async {
    if (city.trim().isEmpty) return;

    _setLoading(showLoader);
    try {
      final weather = await _weatherApiService.getCurrentWeatherByCity(city);
      final forecast = await _weatherApiService.getFiveDayForecastByCity(city);
      _currentWeather = weather;
      _forecast = forecast;
      _activeCity = weather.cityName;
      _errorMessage = null;
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadCurrentLocationWeather() async {
    _setLoading(true);
    try {
      final position = await _locationService.getCurrentPosition();
      final weather = await _weatherApiService.getCurrentWeatherByLocation(
        latitude: position.latitude,
        longitude: position.longitude,
      );
      final forecast = await _weatherApiService.getFiveDayForecastByLocation(
        latitude: position.latitude,
        longitude: position.longitude,
      );
      _currentWeather = weather;
      _forecast = forecast;
      _activeCity = weather.cityName;
      _errorMessage = null;
    } catch (error) {
      _errorMessage = error.toString().replaceFirst('Exception: ', '');
    } finally {
      _setLoading(false);
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
