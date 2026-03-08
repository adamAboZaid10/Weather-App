import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/helpers/enum_api_status.dart';
import 'package:weather_app/features/peresentation/controller/bloc/weather_bloc.dart';
import 'package:weather_app/features/peresentation/views/widgets/custom_additional_info.dart';
import 'package:weather_app/features/peresentation/views/widgets/custom_app_bar_home_screen.dart';
import 'package:weather_app/features/peresentation/views/widgets/custom_search_field.dart';
import 'package:weather_app/features/peresentation/views/widgets/custom_temp_and_city_name.dart';

class HomeScreenBody extends StatelessWidget {
  HomeScreenBody({super.key});
  final TextEditingController cityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state.getWeatherCityState == ApiStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.getWeatherCityState == ApiStatus.success) {
            return Column(
              children: [
                CustomAppBarHomeScreen(),

                SizedBox(height: 50),
                CustomCitySearchField(
                  controller: cityController,
                  onPressed: () {
                    context.read<WeatherBloc>().add(
                      GetWeatherCityEvent(ctiyName: cityController.text),
                    );
                  },
                  onFieldSubmitted: (v) {
                    context.read<WeatherBloc>().add(
                      GetWeatherCityEvent(ctiyName: cityController.text),
                    );
                  },
                ),
                SizedBox(height: 50),
                CustomTempAndCityName(
                  nameCity: state.weather.cityName!,
                  temp: state.weather.tempC!,
                  icon: state.weather.tempC! >= 30
                      ? Icon(Icons.sunny, size: 100, color: Colors.yellow)
                      : Icon(Icons.cloud, size: 100, color: Colors.blue),
                ),
                SizedBox(height: 50),
                CustomAdditionalInfo(
                  windSpead: state.weather.windSpeed!.toDouble(),
                  humidiy: state.weather.humidity!.toDouble(),
                  pressure: state.weather.pressure!.toDouble(),
                  maxTemp: state.weather.maxTemp!.toDouble(),
                  iconColor: state.weather.tempC! >= 30
                      ? Colors.yellow
                      : Colors.blue,
                ),
              ],
            );
          } else if (state.getWeatherCityState == ApiStatus.error) {
            return Text(state.errorMessage);
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}
