import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:weather_app/core/helpers/api_services.dart';
import 'package:weather_app/features/data/data_source/remote_data_source.dart';
import 'package:weather_app/features/data/repo/get_weather_rep_imple.dart';
import 'package:weather_app/features/domain/repo/base_get_weather_rep.dart';
import 'package:weather_app/features/domain/use_cases/get_weather_use_case.dart';
import 'package:weather_app/features/peresentation/controller/bloc/weather_bloc.dart';

final sl = GetIt.instance;

class ServiceLocator {
  static void init() {
    // ApiService
    sl.registerLazySingleton<ApiService>(() => ApiService(Dio()));

    // Data sources
    sl.registerLazySingleton<BaseRemoteDataSource>(
      () => RemoteDataSourceImpl(sl()),
    );

    // Repository
    sl.registerLazySingleton<BaseGetWeatherRep>(() => GetWeatherRepImple(sl()));

    // Use cases
    sl.registerLazySingleton(() => GetWeatherUseCase(sl()));

    // Bloc
    sl.registerFactory(() => WeatherBloc(sl()));
  }
}
