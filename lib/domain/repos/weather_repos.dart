import 'package:weather_app/core/errors/failures.dart';
import 'package:weather_app/domain/entities/weather_entity.dart';

abstract class WeatherRepo {
  Future<(WeatherEntity?, Failure?)> getWeather(String city);
}