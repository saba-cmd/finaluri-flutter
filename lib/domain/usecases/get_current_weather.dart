import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetCurrentWeather {
  final WeatherRepository repository;
  GetCurrentWeather(this.repository);
  Future<WeatherEntity> call(String cityName) => repository.getCurrentWeather(cityName);
}
