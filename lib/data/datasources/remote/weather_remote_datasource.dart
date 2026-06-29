import 'package:dio/dio.dart';

import '../../../core/constants/app_constants.dart';
import '../../models/forecast_model.dart';
import '../../models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getCurrentWeather(String cityName);
  Future<ForecastModel> getForecast(String cityName);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final Dio dio;
  WeatherRemoteDataSourceImpl({required this.dio});

  @override
  Future<WeatherModel> getCurrentWeather(String cityName) async {
    try {
      final place = await _findCity(cityName);
      final data = await _loadForecastData(place, forecastDays: 7);
      return WeatherModel.fromJson(data);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<ForecastModel> getForecast(String cityName) async {
    try {
      final place = await _findCity(cityName);
      final data = await _loadForecastData(place, forecastDays: 7);
      return ForecastModel.fromJson(data);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  Future<_GeoPlace> _findCity(String cityName) async {
    final response = await dio.get(
      '${AppConstants.geocodingBaseUrl}/search',
      queryParameters: {
        'name': cityName,
        'count': 1,
        'language': 'en',
        'format': 'json',
      },
    );

    final data = response.data as Map<String, dynamic>;
    final results = data['results'] as List?;
    if (results == null || results.isEmpty) {
      throw Exception('City not found');
    }

    final first = results.first as Map<String, dynamic>;
    return _GeoPlace(
      name: first['name'] as String? ?? cityName,
      countryCode: first['country_code'] as String? ?? '',
      latitude: (first['latitude'] as num).toDouble(),
      longitude: (first['longitude'] as num).toDouble(),
    );
  }

  Future<Map<String, dynamic>> _loadForecastData(
    _GeoPlace place, {
    required int forecastDays,
  }) async {
    final response = await dio.get(
      '${AppConstants.weatherBaseUrl}/forecast',
      queryParameters: {
        'latitude': place.latitude,
        'longitude': place.longitude,
        'current': [
          'temperature_2m',
          'relative_humidity_2m',
          'apparent_temperature',
          'weather_code',
          'wind_speed_10m',
          'pressure_msl',
        ].join(','),
        'daily': [
          'weather_code',
          'temperature_2m_max',
          'temperature_2m_min',
          'sunrise',
          'sunset',
          'precipitation_probability_max',
        ].join(','),
        'forecast_days': forecastDays,
        'timezone': 'auto',
      },
    );

    final data = Map<String, dynamic>.from(response.data as Map);
    data['cityName'] = place.name;
    data['countryCode'] = place.countryCode;
    data['latitude'] = place.latitude;
    data['longitude'] = place.longitude;
    return data;
  }

  Exception _handleDioException(DioException e) {
    if (e.response?.statusCode == 404) return Exception('City not found');
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return Exception('Connection timeout');
    }
    if (e.type == DioExceptionType.connectionError) {
      return Exception('No internet connection');
    }
    return Exception('Network error: ${e.message}');
  }
}

class _GeoPlace {
  final String name;
  final String countryCode;
  final double latitude;
  final double longitude;

  const _GeoPlace({
    required this.name,
    required this.countryCode,
    required this.latitude,
    required this.longitude,
  });
}
