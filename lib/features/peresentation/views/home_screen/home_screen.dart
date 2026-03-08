import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/helpers/server_locator.dart';
import 'package:weather_app/features/peresentation/controller/bloc/weather_bloc.dart';
import 'package:weather_app/features/peresentation/views/widgets/home_screen_body.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<WeatherBloc>()..add(GetWeatherCityEvent(ctiyName: 'Comoros')),
      child: Scaffold(body: SafeArea(child: HomeScreenBody())),
    );
  }
}
