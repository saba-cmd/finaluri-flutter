import '../entities/weather_entity.dart';
import '../entities/forecast_entity.dart';

abstract class WeatherRepository {
  Future<WeatherEntity> getCurrentWeather(String cityName);
  Future<ForecastEntity> getForecast(String cityName);
}
