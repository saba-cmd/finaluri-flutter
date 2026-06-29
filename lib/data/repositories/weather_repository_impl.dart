import '../../domain/entities/weather_entity.dart';
import '../../domain/entities/forecast_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/remote/weather_remote_datasource.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  WeatherRepositoryImpl({required this.remoteDataSource});

  @override
  Future<WeatherEntity> getCurrentWeather(String cityName) =>
      remoteDataSource.getCurrentWeather(cityName);

  @override
  Future<ForecastEntity> getForecast(String cityName) =>
      remoteDataSource.getForecast(cityName);
}
