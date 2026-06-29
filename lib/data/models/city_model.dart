import '../../domain/entities/city_entity.dart';

class CityModel extends CityEntity {
  const CityModel({
    required super.id,
    required super.name,
    required super.countryCode,
    required super.latitude,
    required super.longitude,
    required super.savedAt,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'] as String,
      name: json['name'] as String,
      countryCode: json['countryCode'] as String? ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      savedAt: DateTime.fromMillisecondsSinceEpoch(json['savedAt'] as int),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'countryCode': countryCode,
      'latitude': latitude,
      'longitude': longitude,
      'savedAt': savedAt.millisecondsSinceEpoch,
    };
  }

  factory CityModel.fromEntity(CityEntity entity) {
    return CityModel(
      id: entity.id,
      name: entity.name,
      countryCode: entity.countryCode,
      latitude: entity.latitude,
      longitude: entity.longitude,
      savedAt: entity.savedAt,
    );
  }
}
