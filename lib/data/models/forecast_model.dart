import '../../domain/entities/forecast_entity.dart';

class ForecastItemModel extends ForecastItemEntity {
  const ForecastItemModel({
    required super.dateTime,
    required super.tempMin,
    required super.tempMax,
    required super.temperature,
    required super.weatherMain,
    required super.weatherDescription,
    required super.weatherIconCode,
    required super.humidity,
    required super.windSpeed,
    required super.precipitationProbability,
  });

  factory ForecastItemModel.fromDailyJson({
    required String date,
    required double tempMin,
    required double tempMax,
    required int weatherCode,
    required double precipitationProbability,
  }) {
    return ForecastItemModel(
      dateTime: DateTime.parse(date),
      tempMin: tempMin,
      tempMax: tempMax,
      temperature: (tempMin + tempMax) / 2,
      weatherMain: _weatherMainFromCode(weatherCode),
      weatherDescription: _weatherDescriptionFromCode(weatherCode),
      weatherIconCode: weatherCode.toString(),
      humidity: 0,
      windSpeed: 0,
      precipitationProbability: precipitationProbability / 100,
    );
  }
}

class ForecastModel extends ForecastEntity {
  const ForecastModel({
    required super.cityName,
    required super.countryCode,
    required super.items,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    final daily = json['daily'] as Map<String, dynamic>;
    final dates = (daily['time'] as List).cast<String>();
    final minTemps = (daily['temperature_2m_min'] as List).cast<num>();
    final maxTemps = (daily['temperature_2m_max'] as List).cast<num>();
    final codes = (daily['weather_code'] as List).cast<num>();
    final precip = ((daily['precipitation_probability_max'] as List?) ??
            List.filled(dates.length, 0))
        .cast<num>();

    final items = <ForecastItemModel>[];
    for (var i = 0; i < dates.length; i++) {
      items.add(
        ForecastItemModel.fromDailyJson(
          date: dates[i],
          tempMin: minTemps[i].toDouble(),
          tempMax: maxTemps[i].toDouble(),
          weatherCode: codes[i].toInt(),
          precipitationProbability: precip[i].toDouble(),
        ),
      );
    }

    return ForecastModel(
      cityName: json['cityName'] as String,
      countryCode: json['countryCode'] as String? ?? '',
      items: items,
    );
  }
}

String _weatherMainFromCode(int code) {
  if (code == 0 || code == 1) return 'Clear';
  if (code == 2 || code == 3) return 'Clouds';
  if (code == 45 || code == 48) return 'Mist';
  if (code >= 51 && code <= 67) return 'Rain';
  if (code >= 71 && code <= 77) return 'Snow';
  if (code >= 80 && code <= 82) return 'Rain';
  if (code >= 85 && code <= 86) return 'Snow';
  if (code >= 95 && code <= 99) return 'Thunderstorm';
  return 'Clouds';
}

String _weatherDescriptionFromCode(int code) {
  switch (code) {
    case 0:
      return 'Clear sky';
    case 1:
      return 'Mainly clear';
    case 2:
      return 'Partly cloudy';
    case 3:
      return 'Overcast';
    case 45:
    case 48:
      return 'Foggy';
    case 51:
    case 53:
    case 55:
      return 'Drizzle';
    case 61:
    case 63:
    case 65:
      return 'Rain';
    case 71:
    case 73:
    case 75:
      return 'Snowfall';
    case 80:
    case 81:
    case 82:
      return 'Rain showers';
    case 95:
    case 96:
    case 99:
      return 'Thunderstorm';
    default:
      return 'Weather update';
  }
}
