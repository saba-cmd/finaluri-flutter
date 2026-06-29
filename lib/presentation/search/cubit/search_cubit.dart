import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/city_entity.dart';
import '../../../domain/entities/weather_entity.dart';
import '../../../domain/repositories/auth_repository.dart';
import '../../../domain/usecases/get_current_weather.dart';
import '../../../domain/usecases/save_city.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final GetCurrentWeather getCurrentWeather;
  final SaveCity saveCity;
  final AuthRepository authRepository;

  SearchCubit({
    required this.getCurrentWeather,
    required this.saveCity,
    required this.authRepository,
  }) : super(const SearchInitial());

  Future<void> searchCity(String cityName) async {
    if (cityName.trim().isEmpty) {
      emit(const SearchInitial());
      return;
    }
    emit(const SearchLoading());
    try {
      final weather = await getCurrentWeather(cityName.trim());
      emit(SearchSuccess(weather: weather));
    } catch (e) {
      final msg = e.toString().contains('City not found')
          ? 'City not found. Please check the name.'
          : e.toString().replaceFirst('Exception: ', '');
      emit(SearchError(message: msg));
    }
  }

  Future<void> addCityToFavourites(WeatherEntity weather) async {
    final userId = authRepository.currentUserId;
    if (userId == null) return;

    final city = CityEntity(
      id: '${weather.cityName}_${weather.countryCode}'.toLowerCase().replaceAll(' ', '_'),
      name: weather.cityName,
      countryCode: weather.countryCode,
      latitude: weather.latitude,
      longitude: weather.longitude,
      savedAt: DateTime.now(),
    );

    try {
      await saveCity(userId, city);
      emit(const SearchCitySaved());
    } catch (e) {
      emit(SearchError(message: e.toString()));
    }
  }

  void reset() => emit(const SearchInitial());
}
