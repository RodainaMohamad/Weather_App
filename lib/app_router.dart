import 'package:flutter/material.dart';
import 'package:weather_app/presentation/screens/Home_screen.dart';
import 'package:weather_app/presentation/screens/Splash_screen.dart';

class AppRouter {
  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case "/":
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case "/home":
        return MaterialPageRoute(builder: (_) => WeatherScreen());
      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}