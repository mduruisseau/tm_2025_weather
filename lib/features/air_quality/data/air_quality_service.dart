import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';
import 'package:tm_2025_weather/core/constants/env_keys.dart';
import 'package:tm_2025_weather/features/air_quality/data/models/air_quality_data.dart';

@singleton
class AirQualityService {
  final Dio dio;

  AirQualityService({required this.dio});

  Future<AirQualityData> fetchAirQuality({
    required double lat,
    required double lng,
    required String day,
  }) async {
    final baseUrl =
        dotenv.env[EnvKeys.airQualityApiBaseUrl] ??
        'https://air-quality-api.open-meteo.com/v1';
    final apiKey = dotenv.env[EnvKeys.airQualityApiKey];

    final response = await dio.get(
      '$baseUrl/air-quality',
      queryParameters: {
        //  'apikey': apiKey,
        'latitude': lat,
        'longitude': lng,
        'timezone': 'Europe/Berlin',
        'start_date': day,
        'end_date': day,
        'hourly': [
          'pm10',
          'pm2_5',
          'carbon_monoxide',
          'carbon_dioxide',
          'nitrogen_dioxide',
          'sulphur_dioxide',
          'ozone',
          'aerosol_optical_depth',
          'dust',
          'uv_index',
          'uv_index_clear_sky',
          'ammonia',
          'methane',
          'alder_pollen',
          'birch_pollen',
          'grass_pollen',
          'mugwort_pollen',
          'olive_pollen',
          'ragweed_pollen',
          'european_aqi',
          'european_aqi_pm2_5',
          'european_aqi_pm10',
          'european_aqi_nitrogen_dioxide',
          'european_aqi_ozone',
          'european_aqi_sulphur_dioxide',
        ],
      },
    );

    if (response.statusCode == 200) {
      return AirQualityData.fromJson(response.data);
    } else {
      log(response.toString());
      throw Exception('Failed to load air quality');
    }
  }
}
