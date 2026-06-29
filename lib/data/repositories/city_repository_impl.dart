import '../../domain/entities/city_entity.dart';
import '../../domain/repositories/city_repository.dart';
import '../datasources/local/city_local_datasource.dart';
import '../models/city_model.dart';

class CityRepositoryImpl implements CityRepository {
  final CityLocalDataSource localDataSource;
  CityRepositoryImpl({required this.localDataSource});

  @override
  Stream<List<CityEntity>> getSavedCities(String userId) =>
      localDataSource.getSavedCities(userId);

  @override
  Future<void> saveCity(String userId, CityEntity city) =>
      localDataSource.saveCity(userId, CityModel.fromEntity(city));

  @override
  Future<void> removeCity(String userId, String cityId) =>
      localDataSource.removeCity(userId, cityId);
}
