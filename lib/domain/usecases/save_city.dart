import '../entities/city_entity.dart';
import '../repositories/city_repository.dart';

class SaveCity {
  final CityRepository repository;
  SaveCity(this.repository);
  Future<void> call(String userId, CityEntity city) => repository.saveCity(userId, city);
}
