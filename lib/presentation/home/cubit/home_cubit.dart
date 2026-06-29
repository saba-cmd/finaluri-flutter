import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/city_entity.dart';
import '../../../domain/repositories/auth_repository.dart';
import '../../../domain/usecases/auth_usecases.dart';
import '../../../domain/usecases/get_saved_cities.dart';
import '../../../domain/usecases/remove_city.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetSavedCities getSavedCities;
  final RemoveCity removeCity;
  final SignOut signOut;
  final AuthRepository authRepository;

  StreamSubscription<List<CityEntity>>? _citiesSubscription;

  HomeCubit({
    required this.getSavedCities,
    required this.removeCity,
    required this.signOut,
    required this.authRepository,
  }) : super(const HomeInitial());

  void loadCities() {
    final userId = authRepository.currentUserId;
    if (userId == null) {
      emit(const HomeCitiesLoaded(cities: []));
      return;
    }

    emit(const HomeLoading());
    _citiesSubscription?.cancel();
    _citiesSubscription = getSavedCities(userId).listen(
      (cities) => emit(HomeCitiesLoaded(cities: cities)),
      onError: (e) => emit(HomeError(message: e.toString())),
    );
  }

  Future<void> deleteCityById(String cityId) async {
    final userId = authRepository.currentUserId;
    if (userId == null) return;
    try {
      await removeCity(userId, cityId);
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }

  Future<void> signOutUser() async {
    await signOut();
    _citiesSubscription?.cancel();
    emit(const HomeCitiesLoaded(cities: []));
  }

  @override
  Future<void> close() {
    _citiesSubscription?.cancel();
    return super.close();
  }
}
