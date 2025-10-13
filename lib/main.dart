import 'package:flutter/material.dart';
import 'package:tm_2025_weather/views/pages/weather_home.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: WeatherHome());
  }
}
