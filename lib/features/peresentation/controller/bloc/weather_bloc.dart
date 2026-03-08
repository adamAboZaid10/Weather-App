import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/helpers/enum_api_status.dart';
import 'package:weather_app/features/domain/entities/weather_entity.dart';
import 'package:weather_app/features/domain/use_cases/get_weather_use_case.dart';
import 'package:meta/meta.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetWeatherUseCase getWeatherUseCase;
  WeatherBloc(this.getWeatherUseCase) : super(WeatherState.init()) {
    on<GetWeatherCityEvent>(getweathercity);
  }
  Future<void> getweathercity(
    GetWeatherCityEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(state.copyWith(getWeatherCityState: ApiStatus.loading));
    var result = await getWeatherUseCase.call(event.ctiyName);
    result.fold(
      (faluire) {
        emit(
          state.copyWith(
            getWeatherCityState: ApiStatus.error,
            errorMessage: faluire.message,
          ),
        );
      },
      (weather) {
        emit(
          state.copyWith(
            getWeatherCityState: ApiStatus.success,
            weather: weather,
          ),
        );
      },
    );
  }
}
