import 'package:equatable/equatable.dart';

class CityEntity extends Equatable {
  final String id;
  final String name;
  final String countryCode;
  final double latitude;
  final double longitude;
  final DateTime savedAt;

  const CityEntity({
    required this.id,
    required this.name,
    required this.countryCode,
    required this.latitude,
    required this.longitude,
    required this.savedAt,
  });

  @override
  List<Object?> get props => [id, name, countryCode];
}
