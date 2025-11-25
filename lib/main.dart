import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tm_2025_weather/core/di/injector.dart';
import 'package:tm_2025_weather/core/presentation/cubit/config_cubit.dart';
import 'package:tm_2025_weather/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:tm_2025_weather/features/auth/presentation/pages/login_screen.dart';
import 'package:tm_2025_weather/features/weather/presentation/cubit/weather_cubit.dart';
import 'package:tm_2025_weather/features/weather/presentation/pages/weather_home.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  await initializeDateFormatting('fr_FR', null);
  await dotenv.load();

  const environment = String.fromEnvironment('ENV', defaultValue: 'dev');
  configureDependencies(environment);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: GetIt.instance<ConfigCubit>()),
        BlocProvider.value(value: GetIt.instance<WeatherCubit>()),
        BlocProvider.value(value: GetIt.instance<AuthCubit>()),
      ],
      child: BlocConsumer<ConfigCubit, ConfigState>(
        listener: (context, state) {
          print(state);
        },
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            home: BlocBuilder<AuthCubit, AuthState>(
              builder: (context, authState) {
                if (authState is AuthAuthenticated) {
                  return WeatherHome();
                }
                return const LoginScreen();
              },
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
