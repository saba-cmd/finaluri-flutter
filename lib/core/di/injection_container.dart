import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../../data/datasources/local/city_local_datasource.dart';
import '../../data/datasources/remote/weather_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/city_repository_impl.dart';
import '../../data/repositories/weather_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/city_repository.dart';
import '../../domain/repositories/weather_repository.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../../domain/usecases/get_current_weather.dart';
import '../../domain/usecases/get_forecast.dart';
import '../../domain/usecases/get_saved_cities.dart';
import '../../domain/usecases/remove_city.dart';
import '../../domain/usecases/save_city.dart';
import '../../presentation/auth/cubit/auth_cubit.dart';
import '../../presentation/home/cubit/home_cubit.dart';
import '../../presentation/search/cubit/search_cubit.dart';
import '../../presentation/weather_detail/cubit/weather_detail_cubit.dart';
import '../config/app_config.dart';
import '../constants/app_constants.dart';

final sl = GetIt.instance;

Future<void> initDependencies({required bool useFirebase}) async {
  AppConfig.firebaseEnabled = useFirebase;

  // ────────────────────────── External ──────────────────────────
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.weatherBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
    dio.interceptors.add(
      LogInterceptor(
        requestBody: false,
        responseBody: false,
        logPrint: (obj) => debugPrint(obj.toString()),
      ),
    );
    return dio;
  });

  if (useFirebase) {
    sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
    sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  }

  // ────────────────────────── Data Sources ──────────────────────────
  sl.registerLazySingleton<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(dio: sl()),
  );

  if (useFirebase) {
    sl.registerLazySingleton<CityLocalDataSource>(
      () => CityFirestoreDataSource(firestore: sl()),
    );
  } else {
    sl.registerLazySingleton<CityLocalDataSource>(InMemoryCityDataSource.new);
  }

  // ────────────────────────── Repositories ──────────────────────────
  sl.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<CityRepository>(
    () => CityRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      firebaseAuth: useFirebase ? sl<FirebaseAuth>() : null,
      useFirebase: useFirebase,
    ),
  );

  // ────────────────────────── Use Cases ──────────────────────────
  sl.registerLazySingleton(() => GetCurrentWeather(sl()));
  sl.registerLazySingleton(() => GetForecast(sl()));
  sl.registerLazySingleton(() => SaveCity(sl()));
  sl.registerLazySingleton(() => RemoveCity(sl()));
  sl.registerLazySingleton(() => GetSavedCities(sl()));
  sl.registerLazySingleton(() => SignIn(sl()));
  sl.registerLazySingleton(() => SignUp(sl()));
  sl.registerLazySingleton(() => SignOut(sl()));
  sl.registerLazySingleton(() => GetAuthStateChanges(sl()));

  // ────────────────────────── Cubits ──────────────────────────
  sl.registerFactory(() => AuthCubit(
        signIn: sl(),
        signUp: sl(),
        signOut: sl(),
        getAuthStateChanges: sl(),
      ));

  sl.registerFactory(() => HomeCubit(
        getSavedCities: sl(),
        removeCity: sl(),
        signOut: sl(),
        authRepository: sl(),
      ));

  sl.registerFactory(() => SearchCubit(
        getCurrentWeather: sl(),
        saveCity: sl(),
        authRepository: sl(),
      ));

  sl.registerFactory(() => WeatherDetailCubit(
        getCurrentWeather: sl(),
        getForecast: sl(),
      ));
}
