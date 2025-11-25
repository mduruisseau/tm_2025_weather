import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';
import 'package:tm_2025_weather/core/constants/env_keys.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_data.dart';

@singleton
class WeatherService {
  final Dio dio;

  WeatherService({required this.dio});

  Future<WeatherData> fetchWeather({
    required double lat,
    required double lng,
  }) async {
    final baseUrl =
        dotenv.env[EnvKeys.weatherApiBaseUrl] ??
        'https://api.open-meteo.com/v1';
    final apiKey = dotenv.env[EnvKeys.weatherApiKey];

    final response = await dio.get(
      '$baseUrl/forecast',
      queryParameters: {
        // 'apikey': apiKey,
        'latitude': lat,
        'longitude': lng,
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
        'hourly': [
          'temperature_2m',
          'relative_humidity_2m',
          'apparent_temperature',
          'dew_point_2m',
          'precipitation_probability',
          'precipitation',
          'rain',
          'showers',
          'snowfall',
          'snow_depth',
          'weather_code',
          'pressure_msl',
          'cloud_cover',
          'surface_pressure',
          'cloud_cover_low',
          'cloud_cover_mid',
          'cloud_cover_high',
          'visibility',
          'evapotranspiration',
          'et0_fao_evapotranspiration',
          'vapour_pressure_deficit',
          'temperature_120m',
          'temperature_180m',
          'temperature_80m',
          'wind_gusts_10m',
          'wind_direction_180m',
          'wind_direction_120m',
          'wind_direction_80m',
          'wind_direction_10m',
          'wind_speed_180m',
          'wind_speed_120m',
          'wind_speed_80m',
          'wind_speed_10m',
          'soil_temperature_0cm',
          'soil_temperature_6cm',
          'soil_temperature_18cm',
          'soil_temperature_54cm',
          'soil_moisture_0_to_1cm',
          'soil_moisture_1_to_3cm',
          'soil_moisture_3_to_9cm',
          'soil_moisture_9_to_27cm',
          'soil_moisture_27_to_81cm',
          'uv_index',
          'uv_index_clear_sky',
          'is_day',
          'sunshine_duration',
          'wet_bulb_temperature_2m',
        ],
      },
    );

    if (response.statusCode == 200) {
      return WeatherData.fromJson(response.data);
    } else {
      throw Exception('Failed to load weather');
    }
  }
}
