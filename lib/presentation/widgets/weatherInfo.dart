import 'package:flutter/material.dart';
import 'package:weather_app/presentation/widgets/infoChip.dart';
import 'package:weather_app/domain/entities/weather_entity.dart';

class WeatherInfoCard extends StatelessWidget {
  final WeatherEntity weather;
  final bool isTablet;

  const WeatherInfoCard({
    super.key,
    required this.weather,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 12,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        padding: EdgeInsets.all(isTablet ? 32 : 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Color(0xFFF8F9FA)],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "${weather.region}, ${weather.country}",
              style: TextStyle(
                fontSize: isTablet ? 28 : 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey[800],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            Text(
              "${weather.tempC.toStringAsFixed(1)}°",
              style: TextStyle(
                fontSize: isTablet ? 90 : 72,
                fontWeight: FontWeight.w300,
                color: Colors.indigo[700],
              ),
            ),
            Text(
              "Feels like ${weather.feelsLikeC.toStringAsFixed(1)}°",
              style: TextStyle(fontSize: isTablet ? 20 : 18, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  "https:${weather.conditionIcon}",
                  width: isTablet ? 80 : 64,
                  height: isTablet ? 80 : 64,
                  errorBuilder: (_, __, ___) => const Icon(Icons.cloud_off, size: 64),
                ),
                const SizedBox(width: 16),
                Flexible(
                  child: Text(
                    weather.conditionText,
                    style: TextStyle(
                      fontSize: isTablet ? 24 : 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.blueGrey[700],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InfoChip(icon: Icons.water_drop, label: "${weather.humidity}%", sub: "Humidity"),
                InfoChip(icon: Icons.air, label: "${weather.windKph.toStringAsFixed(1)} kph", sub: "Wind"),
                InfoChip(icon: Icons.thermostat, label: "${weather.pressureMb.toInt()} mb", sub: "Pressure"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}