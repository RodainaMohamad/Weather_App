import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/data/repo_impl/weatherRepo_impl.dart';
import 'app_router.dart';
import 'business_logic/weather_cubit.dart';
import 'core/api/api_service.dart';
import 'data/sources/weather_src.dart';
import 'domain/usecases/getWeather_usecase.dart';
import 'package:http/http.dart' as http;

void main() {
  final api = ApiService(http.Client());
  final source = WeatherRemoteSource(api);
  final repo = WeatherRepoImpl(source);
  final usecase = GetWeatherUseCase(repo);

  runApp(MyApp(usecase));
}

class MyApp extends StatelessWidget {
  final GetWeatherUseCase usecase;
  final AppRouter router = AppRouter();

  MyApp(this.usecase, {super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => WeatherCubit(usecase)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: router.generateRoute,
      ),
    );
  }
}