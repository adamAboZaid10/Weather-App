import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:weather_app/core/errors/failure.dart';
import 'package:weather_app/features/data/data_source/remote_data_source.dart';
import 'package:weather_app/features/domain/entities/weather_entity.dart';
import 'package:weather_app/features/domain/repo/base_get_weather_rep.dart';

class GetWeatherRepImple extends BaseGetWeatherRep {
  final BaseRemoteDataSource baseRemoteDataSource;
  GetWeatherRepImple(this.baseRemoteDataSource);
  @override
  Future<Either<Failure, WeatherEntity>> getWeather({
    required String cityName,
  }) async {
    try {
      final WeatherEntity weather;

      weather = await baseRemoteDataSource.getWeather(cityName);
      return Right(weather);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure(e.message ?? 'An error occurred'));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
