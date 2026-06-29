import 'package:equatable/equatable.dart';

class ForecastItemEntity extends Equatable {
  final DateTime dateTime;
  final double tempMin;
  final double tempMax;
  final double temperature;
  final String weatherMain;
  final String weatherDescription;
  final String weatherIconCode;
  final int humidity;
  final double windSpeed;
  final double precipitationProbability;

  const ForecastItemEntity({
    required this.dateTime,
    required this.tempMin,
    required this.tempMax,
    required this.temperature,
    required this.weatherMain,
    required this.weatherDescription,
    required this.weatherIconCode,
    required this.humidity,
    required this.windSpeed,
    required this.precipitationProbability,
  });

  @override
  List<Object?> get props => [dateTime, temperature, weatherMain];
}

class ForecastEntity extends Equatable {
  final String cityName;
  final String countryCode;
  final List<ForecastItemEntity> items;

  const ForecastEntity({
    required this.cityName,
    required this.countryCode,
    required this.items,
  });

  List<ForecastItemEntity> get dailyItems {
    final Map<String, ForecastItemEntity> dayMap = {};
    final today = DateTime.now();
    for (final item in items) {
      if (item.dateTime.toLocal().day == today.day) continue;
      final key = '${item.dateTime.year}-${item.dateTime.month}-${item.dateTime.day}';
      if (!dayMap.containsKey(key)) {
        dayMap[key] = item;
      } else {
        final existing = dayMap[key]!;
        if ((item.dateTime.hour - 12).abs() < (existing.dateTime.hour - 12).abs()) {
          dayMap[key] = item;
        }
      }
    }
    return dayMap.values.take(5).toList();
  }

  @override
  List<Object?> get props => [cityName, items];
}
