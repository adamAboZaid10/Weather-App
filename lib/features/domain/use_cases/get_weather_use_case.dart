import 'package:dartz/dartz.dart';
import 'package:weather_app/core/errors/failure.dart';
import 'package:weather_app/core/helpers/default_use_case.dart';
import 'package:weather_app/features/domain/entities/weather_entity.dart';
import 'package:weather_app/features/domain/repo/base_get_weather_rep.dart';

class GetWeatherUseCase extends UseCase<WeatherEntity, String> {
  final BaseGetWeatherRep baseGetWeatherRep;

  GetWeatherUseCase(this.baseGetWeatherRep);

  @override
  Future<Either<Failure, WeatherEntity>> call([String? cityName]) async {
    return await baseGetWeatherRep.getWeather(cityName: cityName!);
  }
}
