import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/presentation/widgets/weatherInfo.dart';
import 'package:weather_app/themes/color_services.dart';
import '../../business_logic/weather_cubit.dart';
import '../widgets/rain_animation.dart';
import '../widgets/sun_animation.dart';

class WeatherScreen extends StatelessWidget {
  WeatherScreen({super.key});

  final TextEditingController cityController = TextEditingController();

  Widget buildAnimation(String condition) {
    final lower = condition.toLowerCase();
    if (lower.contains("sunny") || lower.contains("clear")) {
      return const SunAnimation();
    } else if (lower.contains("rain") ||
        lower.contains("drizzle") ||
        lower.contains("shower")) {
      return const RainAnimation();
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: SmartColors.background,
      appBar: AppBar(
        title: const Text(
          "Weather App",
          style: TextStyle(fontSize: 26, color: SmartColors.primary, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth;
          final isTablet = maxWidth > 600;
          final horizontalPadding = isTablet ? maxWidth * 0.15 : 20.0;
          final cardMaxWidth = isTablet ? 500.0 : double.infinity;

          return Column(
            children: [
              const SizedBox(height: 10),

              // Search Bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: TextField(
                    controller: cityController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) {
                      final city = value.trim();
                      if (city.isNotEmpty) {
                        context.read<WeatherCubit>().fetchWeather(city);
                        FocusScope.of(context).unfocus();
                      }
                    },
                    decoration: InputDecoration(
                      hintText: "Enter city name...",
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: const Icon(Icons.location_city),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () {
                          final city = cityController.text.trim();
                          if (city.isNotEmpty) {
                            context.read<WeatherCubit>().fetchWeather(city);
                            FocusScope.of(context).unfocus();
                          }
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Main Content
              Expanded(
                child: BlocBuilder<WeatherCubit, WeatherState>(
                  builder: (context, state) {
                    if (state is WeatherInitial) {
                      return  const Center(
                        child: Text(
                          "Search for a city to see the weather",
                          style: TextStyle(fontSize: 18, color: SmartColors.primary),
                        ),
                      );
                    }
                    if (state is WeatherLoading) {
                      return const Center(child: CircularProgressIndicator(color: SmartColors.primary));
                    }
                    if (state is WeatherError) {
                      return Center(
                        child: Text(state.msg, style: const TextStyle(color: Colors.redAccent, fontSize: 18)),
                      );
                    }
                    if (state is WeatherLoaded) {
                      final weather = state.weather;
                      return Stack(
                        children: [
                          Positioned.fill(
                            child: IgnorePointer(
                              child: buildAnimation(weather.conditionText),
                            ),
                          ),
                          SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 20),
                            child: Center(
                              child: ConstrainedBox(
                                constraints: BoxConstraints(maxWidth: cardMaxWidth),
                                child: WeatherInfoCard(weather: weather, isTablet: isTablet),
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}