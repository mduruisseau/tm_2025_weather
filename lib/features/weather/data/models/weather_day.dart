import 'package:tm_2025_weather/features/weather/data/models/weather_hour.dart';

class WeatherDay {
  final DateTime time;
  final double weatherCode;
  final double temperature2mMax;
  final double temperature2mMin;
  final double apparentTemperatureMax;
  final double apparentTemperatureMin;
  final DateTime sunset;
  final DateTime sunrise;
  final double daylightDuration;
  final double uvIndexMax;
  final double sunshineDuration;
  final double uvIndexClearSkyMax;
  final double rainSum;
  final double showersSum;
  final double snowfallSum;
  final double precipitationSum;
  final int precipitationHours;
  final int precipitationProbabilityMax;
  final double windSpeed10mMax;
  final double windGusts10mMax;
  final int windDirection10mDominant;
  final double shortwaveRadiationSum;
  final double et0FaoEvapotranspiration;

  final List<WeatherHour> hours;

  WeatherDay({
    required this.time,
    required this.weatherCode,
    required this.temperature2mMax,
    required this.temperature2mMin,
    required this.apparentTemperatureMax,
    required this.apparentTemperatureMin,
    required this.sunset,
    required this.sunrise,
    required this.daylightDuration,
    required this.uvIndexMax,
    required this.sunshineDuration,
    required this.uvIndexClearSkyMax,
    required this.rainSum,
    required this.showersSum,
    required this.snowfallSum,
    required this.precipitationSum,
    required this.precipitationHours,
    required this.precipitationProbabilityMax,
    required this.windSpeed10mMax,
    required this.windGusts10mMax,
    required this.windDirection10mDominant,
    required this.shortwaveRadiationSum,
    required this.et0FaoEvapotranspiration,
    required this.hours,
  });
}
