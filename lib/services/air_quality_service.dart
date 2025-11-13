import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:tm_2025_weather/models/air_quality/air_quality_data.dart';

class AirQualityService {
  static final AirQualityService _instance = AirQualityService._internal();

  factory AirQualityService() {
    return _instance;
  }

  AirQualityService._internal();

  Future<AirQualityData> fetchWeather({
    required double lat,
    required double lng,
    required String day,
  }) async {
    final uri = Uri(
      scheme: 'https',
      host: 'air-quality-api.open-meteo.com',
      path: 'v1/air-quality',
      queryParameters: {
        'latitude': lat.toString(),
        'longitude': lng.toString(),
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

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return AirQualityData.fromJson(jsonDecode(response.body));
    } else {
      print(response);
      throw Exception('Failed to load air quality');
    }
  }
}
