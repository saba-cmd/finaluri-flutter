import '../../domain/entities/weather_entity.dart';

class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.cityName,
    required super.countryCode,
    required super.latitude,
    required super.longitude,
    required super.temperature,
    required super.feelsLike,
    required super.tempMin,
    required super.tempMax,
    required super.humidity,
    required super.windSpeed,
    required super.visibility,
    required super.pressure,
    required super.weatherMain,
    required super.weatherDescription,
    required super.weatherIconCode,
    required super.sunrise,
    required super.sunset,
    required super.observedAt,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    final daily = json['daily'] as Map<String, dynamic>;
    final code = (current['weather_code'] as num?)?.toInt() ?? 0;
    final maxTemps = (daily['temperature_2m_max'] as List?) ?? const [];
    final minTemps = (daily['temperature_2m_min'] as List?) ?? const [];
    final sunriseList = (daily['sunrise'] as List?) ?? const [];
    final sunsetList = (daily['sunset'] as List?) ?? const [];

    return WeatherModel(
      cityName: json['cityName'] as String,
      countryCode: json['countryCode'] as String? ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      temperature: (current['temperature_2m'] as num).toDouble(),
      feelsLike: (current['apparent_temperature'] as num?)?.toDouble() ??
          (current['temperature_2m'] as num).toDouble(),
      tempMin: minTemps.isEmpty ? (current['temperature_2m'] as num).toDouble() : (minTemps.first as num).toDouble(),
      tempMax: maxTemps.isEmpty ? (current['temperature_2m'] as num).toDouble() : (maxTemps.first as num).toDouble(),
      humidity: (current['relative_humidity_2m'] as num?)?.toInt() ?? 0,
      windSpeed: (current['wind_speed_10m'] as num?)?.toDouble() ?? 0,
      visibility: 10000,
      pressure: (current['pressure_msl'] as num?)?.round() ?? 0,
      weatherMain: _weatherMainFromCode(code),
      weatherDescription: _weatherDescriptionFromCode(code),
      weatherIconCode: code.toString(),
      sunrise: sunriseList.isEmpty ? DateTime.now() : DateTime.parse(sunriseList.first as String),
      sunset: sunsetList.isEmpty ? DateTime.now() : DateTime.parse(sunsetList.first as String),
      observedAt: DateTime.parse(current['time'] as String),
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
