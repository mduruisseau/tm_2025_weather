import 'package:json_annotation/json_annotation.dart';

part 'weather_hourly.g.dart';

@JsonSerializable()
class WeatherHourly {
  final List<DateTime> time;

  @JsonKey(name: 'temperature_2m')
  final List<double> temperature2m;

  @JsonKey(name: 'relative_humidity_2m')
  final List<int> relativeHumidity2m;

  @JsonKey(name: 'apparent_temperature')
  final List<double> apparentTemperature;

  @JsonKey(name: 'dew_point_2m')
  final List<double> dewPoint2m;

  @JsonKey(name: 'precipitation_probability')
  final List<int> precipitationProbability;

  final List<double> precipitation;
  final List<double> rain;
  final List<double> showers;
  final List<double> snowfall;

  @JsonKey(name: 'snow_depth')
  final List<double> snowDepth;

  @JsonKey(name: 'weather_code')
  final List<double> weatherCode;

  @JsonKey(name: 'pressure_msl')
  final List<double> pressureMsl;

  @JsonKey(name: 'cloud_cover')
  final List<int> cloudCover;

  @JsonKey(name: 'surface_pressure')
  final List<double> surfacePressure;

  @JsonKey(name: 'cloud_cover_low')
  final List<int> cloudCoverLow;

  @JsonKey(name: 'cloud_cover_mid')
  final List<int> cloudCoverMid;

  @JsonKey(name: 'cloud_cover_high')
  final List<int> cloudCoverHigh;

  final List<int> visibility;
  final List<double> evapotranspiration;

  @JsonKey(name: 'et0_fao_evapotranspiration')
  final List<double> et0FaoEvapotranspiration;

  @JsonKey(name: 'vapour_pressure_deficit')
  final List<double> vapourPressureDeficit;

  @JsonKey(name: 'wind_speed_10m')
  final List<double> windSpeed10m;

  @JsonKey(name: 'wind_speed_80m')
  final List<double> windSpeed80m;

  @JsonKey(name: 'wind_speed_120m')
  final List<double> windSpeed120m;

  @JsonKey(name: 'wind_speed_180m')
  final List<double> windSpeed180m;

  @JsonKey(name: 'wind_direction_10m')
  final List<int> windDirection10m;

  @JsonKey(name: 'wind_direction_80m')
  final List<int> windDirection80m;

  @JsonKey(name: 'wind_direction_120m')
  final List<int> windDirection120m;

  @JsonKey(name: 'wind_direction_180m')
  final List<int> windDirection180m;

  @JsonKey(name: 'wind_gusts_10m')
  final List<double> windGusts10m;

  @JsonKey(name: 'is_day')
  final List<int> isDay;

  WeatherHourly({
    required this.time,
    required this.temperature2m,
    required this.relativeHumidity2m,
    required this.apparentTemperature,
    required this.dewPoint2m,
    required this.precipitationProbability,
    required this.precipitation,
    required this.rain,
    required this.showers,
    required this.snowfall,
    required this.snowDepth,
    required this.weatherCode,
    required this.pressureMsl,
    required this.cloudCover,
    required this.surfacePressure,
    required this.cloudCoverLow,
    required this.cloudCoverMid,
    required this.cloudCoverHigh,
    required this.visibility,
    required this.evapotranspiration,
    required this.et0FaoEvapotranspiration,
    required this.vapourPressureDeficit,
    required this.windSpeed10m,
    required this.windSpeed80m,
    required this.windSpeed120m,
    required this.windSpeed180m,
    required this.windDirection10m,
    required this.windDirection80m,
    required this.windDirection120m,
    required this.windDirection180m,
    required this.windGusts10m,
    required this.isDay,
  });

  factory WeatherHourly.fromJson(Map<String, dynamic> json) =>
      _$WeatherHourlyFromJson(json);

  Map<String, dynamic> toJson() => _$WeatherHourlyToJson(this);
}
