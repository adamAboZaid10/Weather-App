import 'package:dartz/dartz.dart';
import 'package:weather_app/core/errors/failure.dart';
import 'package:weather_app/features/domain/entities/weather_entity.dart';

abstract class BaseGetWeatherRep {
  Future<Either<Failure, WeatherEntity>> getWeather({required String cityName});
}
