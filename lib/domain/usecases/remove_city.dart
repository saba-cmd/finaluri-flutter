import '../repositories/city_repository.dart';

class RemoveCity {
  final CityRepository repository;
  RemoveCity(this.repository);
  Future<void> call(String userId, String cityId) => repository.removeCity(userId, cityId);
}
