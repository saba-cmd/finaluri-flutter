import '../entities/city_entity.dart';

abstract class CityRepository {
  Stream<List<CityEntity>> getSavedCities(String userId);
  Future<void> saveCity(String userId, CityEntity city);
  Future<void> removeCity(String userId, String cityId);
}
