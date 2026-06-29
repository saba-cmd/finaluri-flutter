import '../entities/forecast_entity.dart';
import '../repositories/weather_repository.dart';

class GetForecast {
  final WeatherRepository repository;
  GetForecast(this.repository);
  Future<ForecastEntity> call(String cityName) => repository.getForecast(cityName);
}
