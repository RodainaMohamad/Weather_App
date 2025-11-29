class WeatherEntity {
  final double tempC;
  final double feelsLikeC;
  final String country;
  final String region;
  final String conditionText;
  final String conditionIcon;
  final int humidity;
  final double windKph;
  final double pressureMb;

  WeatherEntity({
    required this.tempC,
    required this.feelsLikeC,
    required this.country,
    required this.region,
    required this.conditionText,
    required this.conditionIcon,
    required this.humidity,
    required this.windKph,
    required this.pressureMb,
  });
}