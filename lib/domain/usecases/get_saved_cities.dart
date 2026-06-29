import '../entities/city_entity.dart';
import '../repositories/city_repository.dart';

class GetSavedCities {
  final CityRepository repository;
  GetSavedCities(this.repository);
  Stream<List<CityEntity>> call(String userId) => repository.getSavedCities(userId);
}
