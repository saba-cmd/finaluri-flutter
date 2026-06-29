import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/city_model.dart';

abstract class CityLocalDataSource {
  Stream<List<CityModel>> getSavedCities(String userId);
  Future<void> saveCity(String userId, CityModel city);
  Future<void> removeCity(String userId, String cityId);
}

class CityFirestoreDataSource implements CityLocalDataSource {
  final FirebaseFirestore firestore;
  CityFirestoreDataSource({required this.firestore});

  CollectionReference<Map<String, dynamic>> _citiesRef(String userId) {
    return firestore.collection('users').doc(userId).collection('saved_cities');
  }

  @override
  Stream<List<CityModel>> getSavedCities(String userId) {
    return _citiesRef(userId)
        .orderBy('savedAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => CityModel.fromJson({'id': doc.id, ...doc.data()}))
            .toList());
  }

  @override
  Future<void> saveCity(String userId, CityModel city) =>
      _citiesRef(userId).doc(city.id).set(city.toJson());

  @override
  Future<void> removeCity(String userId, String cityId) =>
      _citiesRef(userId).doc(cityId).delete();
}

class InMemoryCityDataSource implements CityLocalDataSource {
  final Map<String, Map<String, CityModel>> _storage = {};
  final Map<String, StreamController<List<CityModel>>> _controllers = {};

  StreamController<List<CityModel>> _controllerFor(String userId) {
    return _controllers.putIfAbsent(
      userId,
      () => StreamController<List<CityModel>>.broadcast(),
    );
  }

  List<CityModel> _citiesFor(String userId) {
    final cities = _storage[userId]?.values.toList() ?? <CityModel>[];
    cities.sort((a, b) => b.savedAt.compareTo(a.savedAt));
    return cities;
  }

  void _emit(String userId) {
    _controllerFor(userId).add(_citiesFor(userId));
  }

  @override
  Stream<List<CityModel>> getSavedCities(String userId) {
    final controller = _controllerFor(userId);
    Future.microtask(() => controller.add(_citiesFor(userId)));
    return controller.stream;
  }

  @override
  Future<void> saveCity(String userId, CityModel city) async {
    _storage.putIfAbsent(userId, () => {});
    _storage[userId]![city.id] = city;
    _emit(userId);
  }

  @override
  Future<void> removeCity(String userId, String cityId) async {
    _storage[userId]?.remove(cityId);
    _emit(userId);
  }
}
