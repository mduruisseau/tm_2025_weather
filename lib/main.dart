import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tm_2025_weather/cubit/config_cubit.dart';
import 'package:tm_2025_weather/cubit/weather_cubit.dart';
import 'package:tm_2025_weather/views/pages/weather_home.dart';

void main() async {
  await initializeDateFormatting('fr_FR', null);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ConfigCubit(),
      child: BlocConsumer<ConfigCubit, ConfigState>(
        listener: (context, state) {
          print(state);
        },
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            home: BlocProvider(
              create: (context) => WeatherCubit(),
              child: WeatherHome(),
            ),
            theme: ThemeData.from(
              colorScheme: ColorScheme.fromSeed(
                seedColor: state.config.primaryColor,
              ),
            ),
          );
        },
      ),
    );
  }
}
