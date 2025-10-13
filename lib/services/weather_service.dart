import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:tm_2025_weather/models/weather_data.dart';

class WeatherService {
  static final WeatherService _instance = WeatherService._internal();

  factory WeatherService() {
    return _instance;
  }

  WeatherService._internal();

  Future<WeatherData> fetchWeather({
    required double lat,
    required double lng,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: 'api.open-meteo.com',
      path: 'v1/forecast',
      queryParameters: {
        'latitude': lat.toString(),
        'longitude': lng.toString(),
        'timezone': 'Europe/Berlin',
        'current': [
          'temperature_2m',
          'relative_humidity_2m',
          'apparent_temperature',
          'is_day',
          'precipitation',
          'rain',
          'showers',
          'snowfall',
          'weather_code',
          'cloud_cover',
          'pressure_msl',
          'surface_pressure',
          'wind_speed_10m',
          'wind_direction_10m',
          'wind_gusts_10m',
        ],
        'daily': [
          'weather_code',
          'temperature_2m_max',
          'temperature_2m_min',
          'apparent_temperature_max',
          'apparent_temperature_min',
          'sunset',
          'sunrise',
          'daylight_duration',
          'uv_index_max',
          'sunshine_duration',
          'uv_index_clear_sky_max',
          'rain_sum',
          'showers_sum',
          'snowfall_sum',
          'precipitation_sum',
          'precipitation_hours',
          'precipitation_probability_max',
          'wind_speed_10m_max',
          'wind_gusts_10m_max',
          'wind_direction_10m_dominant',
          'shortwave_radiation_sum',
          'et0_fao_evapotranspiration',
        ],
      },
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return WeatherData.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load weather');
    }
  }
}
