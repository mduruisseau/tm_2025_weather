import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tm_2025_weather/views/pages/weather_home.dart';

void main() async {
  await initializeDateFormatting('fr_FR', null);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherHome(),
      theme: ThemeData.from(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
    );
  }
}
