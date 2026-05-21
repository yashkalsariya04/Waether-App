import '../utils/app_constants.dart';

class Forecast {
  const Forecast({
    required this.dateTime,
    required this.temperature,
    required this.minTemperature,
    required this.maxTemperature,
    required this.humidity,
    required this.windSpeed,
    required this.condition,
    required this.description,
    required this.iconCode,
  });

  final DateTime dateTime;
  final double temperature;
  final double minTemperature;
  final double maxTemperature;
  final int humidity;
  final double windSpeed;
  final String condition;
  final String description;
  final String iconCode;

  String get iconUrl => '${AppConstants.iconBaseUrl}/$iconCode@2x.png';

  factory Forecast.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final weather = (json['weather'] as List).first as Map<String, dynamic>;
    final wind = json['wind'] as Map<String, dynamic>;

    return Forecast(
      dateTime: DateTime.parse(json['dt_txt'] as String),
      temperature: (main['temp'] as num).toDouble(),
      minTemperature: (main['temp_min'] as num).toDouble(),
      maxTemperature: (main['temp_max'] as num).toDouble(),
      humidity: main['humidity'] as int? ?? 0,
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0,
      condition: weather['main'] as String? ?? '',
      description: weather['description'] as String? ?? '',
      iconCode: weather['icon'] as String? ?? '01d',
    );
  }
}
