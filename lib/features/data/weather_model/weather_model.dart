import 'package:weather_app/features/domain/entities/weather_entity.dart';

import 'current.dart';
import 'location.dart';

class WeatherModel extends WeatherEntity {
  Location? location;
  Current? current;

  WeatherModel({this.location, this.current})
    : super(
        cityName: location?.name,
        tempC: current?.tempC,
        maxTemp: current?.tempC,
        humidity: current?.humidity,
        windSpeed: current?.windKph,
        pressure: current?.pressureIn,
      );

  factory WeatherModel.fromJson(Map<String, dynamic> json) => WeatherModel(
    location: json['location'] == null
        ? null
        : Location.fromJson(json['location'] as Map<String, dynamic>),
    current: json['current'] == null
        ? null
        : Current.fromJson(json['current'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'location': location?.toJson(),
    'current': current?.toJson(),
  };
}
