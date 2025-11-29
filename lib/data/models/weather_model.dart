import 'package:weather_app/domain/entities/weather_entity.dart';

class WeatherModel extends WeatherEntity {
  WeatherModel({
    required double tempC,
    required double feelsLikeC,
    required String country,
    required String region,
    required String conditionText,
    required String conditionIcon,
    required int humidity,
    required double windKph,
    required double pressureMb,
  }) : super(
    tempC: tempC,
    feelsLikeC: feelsLikeC,
    country: country,
    region: region,
    conditionText: conditionText,
    conditionIcon: conditionIcon,
    humidity: humidity,
    windKph: windKph,
    pressureMb: pressureMb,
  );

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final current = json['current'];
    final location = json['location'];

    return WeatherModel(
      tempC: (current['temp_c'] as num).toDouble(),           // ← MUST CONVERT
      feelsLikeC: (current['feelslike_c'] as num).toDouble(), // ← MUST CONVERT
      country: location['country'] as String,
      region: location['region'] as String? ?? 'Unknown',
      conditionText: current['condition']['text'] as String,
      conditionIcon: current['condition']['icon'] as String,
      humidity: current['humidity'] as int,
      windKph: (current['wind_kph'] as num).toDouble(),       // ← MUST CONVERT
      pressureMb: (current['pressure_mb'] as num).toDouble(), // ← MUST CONVERT
    );
  }
}