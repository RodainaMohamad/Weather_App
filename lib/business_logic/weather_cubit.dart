import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/domain/entities/weather_entity.dart';
import '../domain/usecases/getWeather_usecase.dart';

class WeatherState {}

class WeatherInitial extends WeatherState {}

class WeatherLoading extends WeatherState {}

class WeatherLoaded extends WeatherState {
  final WeatherEntity weather;
  WeatherLoaded(this.weather);
}

class WeatherError extends WeatherState {
  final String msg;
  WeatherError(this.msg);
}

class WeatherCubit extends Cubit<WeatherState> {
  final GetWeatherUseCase usecase;

  WeatherCubit(this.usecase) : super(WeatherInitial());

  Future<void> fetchWeather(String city) async {
    emit(WeatherLoading());
    final (weather, failure) = await usecase(city);

    if (failure != null) {
      emit(WeatherError(failure.toString()));
    } else {
      emit(WeatherLoaded(weather!));
    }
  }
}