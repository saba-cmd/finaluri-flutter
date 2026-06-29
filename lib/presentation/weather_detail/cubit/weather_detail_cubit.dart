import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/forecast_entity.dart';
import '../../../domain/entities/weather_entity.dart';
import '../../../domain/usecases/get_current_weather.dart';
import '../../../domain/usecases/get_forecast.dart';

part 'weather_detail_state.dart';

class WeatherDetailCubit extends Cubit<WeatherDetailState> {
  final GetCurrentWeather getCurrentWeather;
  final GetForecast getForecast;

  WeatherDetailCubit({
    required this.getCurrentWeather,
    required this.getForecast,
  }) : super(const WeatherDetailInitial());

  Future<void> loadWeather(String cityName) async {
    emit(const WeatherDetailLoading());
    try {
      final results = await Future.wait([
        getCurrentWeather(cityName),
        getForecast(cityName),
      ]);
      emit(WeatherDetailLoaded(
        weather: results[0] as WeatherEntity,
        forecast: results[1] as ForecastEntity,
      ));
    } catch (e) {
      emit(WeatherDetailError(message: e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> refresh(String cityName) => loadWeather(cityName);
}
