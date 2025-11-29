import 'package:weather_app/data/sources/weather_src.dart';
import 'package:weather_app/core/errors/failures.dart';
import 'package:weather_app/domain/entities/weather_entity.dart';
import 'package:weather_app/domain/repos/weather_repos.dart';

class WeatherRepoImpl implements WeatherRepo {
  final WeatherRemoteSource source;

  WeatherRepoImpl(this.source);

  @override
  Future<(WeatherEntity?, Failure?)> getWeather(String city) async {
    try {
      final model = await source.getWeather(city);

      final entity = WeatherEntity(
        tempC: (model.tempC as num).toDouble(),
        feelsLikeC: (model.feelsLikeC as num).toDouble(),
        country: model.country,
        region: model.region,
        conditionText: model.conditionText,
        conditionIcon: model.conditionIcon,
        humidity: model.humidity,
        windKph: (model.windKph as num).toDouble(),
        pressureMb: (model.pressureMb as num).toDouble(),
      );

      return (entity, null);
    } catch (e) {
      return (null, ServerFailure(e.toString()));
    }
  }
}