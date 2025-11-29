import 'package:weather_app/domain/repos/weather_repos.dart';

class GetWeatherUseCase {
  final WeatherRepo repo;

  GetWeatherUseCase(this.repo);

  Future call(String city) async {
    return await repo.getWeather(city);
  }
}