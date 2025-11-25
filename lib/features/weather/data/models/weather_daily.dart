import 'package:json_annotation/json_annotation.dart';

part 'weather_daily.g.dart';

@JsonSerializable()
class WeatherDaily {
  final List<DateTime> time;

  @JsonKey(name: 'weather_code')
  final List<double> weatherCode;

  @JsonKey(name: 'temperature_2m_max')
  final List<double> temperature2mMax;

  @JsonKey(name: 'temperature_2m_min')
  final List<double> temperature2mMin;

  @JsonKey(name: 'apparent_temperature_max')
  final List<double> apparentTemperatureMax;

  @JsonKey(name: 'apparent_temperature_min')
  final List<double> apparentTemperatureMin;

  final List<DateTime> sunset;
  final List<DateTime> sunrise;

  @JsonKey(name: 'daylight_duration')
  final List<double> daylightDuration;

  @JsonKey(name: 'uv_index_max')
  final List<double> uvIndexMax;

  @JsonKey(name: 'sunshine_duration')
  final List<double> sunshineDuration;

  @JsonKey(name: 'uv_index_clear_sky_max')
  final List<double> uvIndexClearSkyMax;

  @JsonKey(name: 'rain_sum')
  final List<double> rainSum;

  @JsonKey(name: 'showers_sum')
  final List<double> showersSum;

  @JsonKey(name: 'snowfall_sum')
  final List<double> snowfallSum;

  @JsonKey(name: 'precipitation_sum')
  final List<double> precipitationSum;

  @JsonKey(name: 'precipitation_hours')
  final List<int> precipitationHours;

  @JsonKey(name: 'precipitation_probability_max')
  final List<int> precipitationProbabilityMax;

  @JsonKey(name: 'wind_speed_10m_max')
  final List<double> windSpeed10mMax;

  @JsonKey(name: 'wind_gusts_10m_max')
  final List<double> windGusts10mMax;

  @JsonKey(name: 'wind_direction_10m_dominant')
  final List<int> windDirection10mDominant;

  @JsonKey(name: 'shortwave_radiation_sum')
  final List<double> shortwaveRadiationSum;

  @JsonKey(name: 'et0_fao_evapotranspiration')
  final List<double> et0FaoEvapotranspiration;

  WeatherDaily({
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
  });

  factory WeatherDaily.fromJson(Map<String, dynamic> json) =>
      _$WeatherDailyFromJson(json);

  Map<String, dynamic> toJson() => _$WeatherDailyToJson(this);
}
