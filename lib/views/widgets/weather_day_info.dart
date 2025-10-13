import 'package:flutter/material.dart';
import 'package:tm_2025_weather/models/weather_day.dart';
import 'package:tm_2025_weather/views/widgets/weather_image.dart';

class WeatherDayInfo extends StatelessWidget {
  const WeatherDayInfo({super.key, required this.weatherDay});

  final WeatherDay weatherDay;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        WeatherImage(weatherCode: weatherDay.weatherCode),
        Text(" ==> " + weatherDay.time),
      ],
    );
  }
}
