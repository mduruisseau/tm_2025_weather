import 'package:flutter/material.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_current.dart';
import 'package:tm_2025_weather/features/weather/presentation/widgets/weather_image.dart';

class WeatherCurrentInfo extends StatelessWidget {
  final WeatherCurrent currentWeather;

  const WeatherCurrentInfo({super.key, required this.currentWeather});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: WeatherImage(weatherCode: currentWeather.weatherCode),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Température : ${currentWeather.temperature}°C"),
                Text("Vitesse du vent : ${currentWeather.windSpeed} km/h"),
                Text("Pluie : ${currentWeather.precipitation} mm"),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Humidité : ${currentWeather.relativeHumidity}%"),
                Text("Direction du vent : ${currentWeather.windDirection}°"),
                Text("Nuage : ${currentWeather.cloudCover} %"),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
