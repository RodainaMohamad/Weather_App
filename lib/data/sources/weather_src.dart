import 'dart:convert';
import 'package:weather_app/data/models/weather_model.dart';
import '../../constants/app_constants.dart';
import '../../core/api/api_service.dart';

class WeatherRemoteSource {
  final ApiService api;

  WeatherRemoteSource(this.api);

  Future<WeatherModel> getWeather(String city) async {
    final url = "${AppConstants.baseUrl}$city";

    final response = await api.get(url);

    final jsonData = json.decode(response);

    return WeatherModel.fromJson(jsonData);
  }
}