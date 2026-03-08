part of 'weather_bloc.dart';

@immutable
sealed class WeatherEvent extends Equatable {
  const WeatherEvent();
}

class GetWeatherCityEvent extends WeatherEvent {
  final String ctiyName;

  const GetWeatherCityEvent({required this.ctiyName});
  @override
  List<Object> get props => [];
}
