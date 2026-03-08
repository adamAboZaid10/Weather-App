import 'package:weather_app/core/helpers/api_services.dart';
import 'package:weather_app/features/data/weather_model/weather_model.dart';
import 'package:weather_app/features/domain/entities/weather_entity.dart';

abstract class BaseRemoteDataSource {
  Future<WeatherEntity> getWeather(String cityName);
}

class RemoteDataSourceImpl implements BaseRemoteDataSource {
  final ApiService apiService;
  RemoteDataSourceImpl(this.apiService);
  @override
  Future<WeatherModel> getWeather(String cityName) async {
    var data = await apiService.get(endpoint: 'q=$cityName&aqi=no');
    return WeatherModel.fromJson(data);
  }
}
