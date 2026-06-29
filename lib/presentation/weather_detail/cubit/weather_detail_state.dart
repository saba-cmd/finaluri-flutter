part of 'weather_detail_cubit.dart';

abstract class WeatherDetailState extends Equatable {
  const WeatherDetailState();
  @override
  List<Object?> get props => [];
}

class WeatherDetailInitial extends WeatherDetailState {
  const WeatherDetailInitial();
}

class WeatherDetailLoading extends WeatherDetailState {
  const WeatherDetailLoading();
}

class WeatherDetailLoaded extends WeatherDetailState {
  final WeatherEntity weather;
  final ForecastEntity forecast;
  const WeatherDetailLoaded({required this.weather, required this.forecast});
  @override
  List<Object?> get props => [weather, forecast];
}

class WeatherDetailError extends WeatherDetailState {
  final String message;
  const WeatherDetailError({required this.message});
  @override
  List<Object?> get props => [message];
}
