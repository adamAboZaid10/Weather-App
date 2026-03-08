part of 'weather_bloc.dart';

class WeatherState extends Equatable {
  final WeatherEntity weather;
  final ApiStatus getWeatherCityState;
  final String errorMessage;

  const WeatherState({
    required this.weather,
    required this.getWeatherCityState,
    required this.errorMessage,
  });

  factory WeatherState.init() {
    return WeatherState(
      weather: WeatherEntity(),
      getWeatherCityState: ApiStatus.none,
      errorMessage: '',
    );
  }

  WeatherState copyWith({
    WeatherEntity? weather,
    ApiStatus? getWeatherCityState,
    String? errorMessage,
  }) {
    return WeatherState(
      weather: weather ?? this.weather,
      getWeatherCityState: getWeatherCityState ?? this.getWeatherCityState,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object> get props => [weather, getWeatherCityState, errorMessage];
}
