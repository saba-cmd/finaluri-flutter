import 'package:equatable/equatable.dart';

class WeatherEntity extends Equatable {
  final String cityName;
  final String countryCode;
  final double latitude;
  final double longitude;
  final double temperature;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int humidity;
  final double windSpeed;
  final int visibility;
  final int pressure;
  final String weatherMain;
  final String weatherDescription;
  final String weatherIconCode;
  final DateTime sunrise;
  final DateTime sunset;
  final DateTime observedAt;

  const WeatherEntity({
    required this.cityName,
    required this.countryCode,
    required this.latitude,
    required this.longitude,
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.windSpeed,
    required this.visibility,
    required this.pressure,
    required this.weatherMain,
    required this.weatherDescription,
    required this.weatherIconCode,
    required this.sunrise,
    required this.sunset,
    required this.observedAt,
  });

  @override
  List<Object?> get props => [
        cityName,
        countryCode,
        latitude,
        longitude,
        temperature,
        feelsLike,
        humidity,
        windSpeed,
        weatherMain,
        observedAt,
      ];
}
