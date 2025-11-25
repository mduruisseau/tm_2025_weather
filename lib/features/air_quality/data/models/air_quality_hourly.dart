import 'package:json_annotation/json_annotation.dart';
import 'package:tm_2025_weather/features/air_quality/data/models/air_quality_hour.dart';

part 'air_quality_hourly.g.dart';

@JsonSerializable()
class AirQualityHourly {
  @JsonKey(name: 'time')
  final List<DateTime> time;

  @JsonKey(name: 'pm10')
  final List<double> pm10;

  @JsonKey(name: 'pm2_5')
  final List<double> pm2p5;

  @JsonKey(name: 'carbon_monoxide')
  final List<double> carbonMonoxide;

  @JsonKey(name: 'carbon_dioxide')
  final List<double> carbonDioxide;

  @JsonKey(name: 'nitrogen_dioxide')
  final List<double> nitrogenDioxide;

  @JsonKey(name: 'sulphur_dioxide')
  final List<double> sulphurDioxide;

  @JsonKey(name: 'ozone')
  final List<double> ozone;

  @JsonKey(name: 'aerosol_optical_depth')
  final List<double> aerosolOpticalDepth;

  @JsonKey(name: 'dust')
  final List<double> dust;

  @JsonKey(name: 'uv_index')
  final List<double> uvIndex;

  @JsonKey(name: 'uv_index_clear_sky')
  final List<double> uvIndexClearSky;

  @JsonKey(name: 'ammonia')
  final List<double> ammonia;

  @JsonKey(name: 'methane')
  final List<double> methane;

  @JsonKey(name: 'alder_pollen')
  final List<double> alderPollen;

  @JsonKey(name: 'birch_pollen')
  final List<double> birchPollen;

  @JsonKey(name: 'grass_pollen')
  final List<double> grassPollen;

  @JsonKey(name: 'mugwort_pollen')
  final List<double> mugwortPollen;

  @JsonKey(name: 'olive_pollen')
  final List<double> olivePollen;

  @JsonKey(name: 'ragweed_pollen')
  final List<double> ragweedPollen;

  @JsonKey(name: 'european_aqi')
  final List<double> europeanAqi;

  @JsonKey(name: 'european_aqi_pm2_5')
  final List<double> europeanAqiPm2p5;

  @JsonKey(name: 'european_aqi_pm10')
  final List<double> europeanAqiPm10;

  @JsonKey(name: 'european_aqi_nitrogen_dioxide')
  final List<double> europeanAqiNitrogenDioxide;

  @JsonKey(name: 'european_aqi_ozone')
  final List<double> europeanAqiOzone;

  @JsonKey(name: 'european_aqi_sulphur_dioxide')
  final List<double> europeanAqiSulphurDioxide;

  const AirQualityHourly({
    required this.time,
    required this.pm10,
    required this.pm2p5,
    required this.carbonMonoxide,
    required this.carbonDioxide,
    required this.nitrogenDioxide,
    required this.sulphurDioxide,
    required this.ozone,
    required this.aerosolOpticalDepth,
    required this.dust,
    required this.uvIndex,
    required this.uvIndexClearSky,
    required this.ammonia,
    required this.methane,
    required this.alderPollen,
    required this.birchPollen,
    required this.grassPollen,
    required this.mugwortPollen,
    required this.olivePollen,
    required this.ragweedPollen,
    required this.europeanAqi,
    required this.europeanAqiPm2p5,
    required this.europeanAqiPm10,
    required this.europeanAqiNitrogenDioxide,
    required this.europeanAqiOzone,
    required this.europeanAqiSulphurDioxide,
  });

  factory AirQualityHourly.fromJson(Map<String, dynamic> json) =>
      _$AirQualityHourlyFromJson(json);

  Map<String, dynamic> toJson() => _$AirQualityHourlyToJson(this);

  List<AirQualityHour> toAirQualityHourList() {
    List<AirQualityHour> dataPoints = [];

    for (int i = 0; i < time.length; i++) {
      dataPoints.add(
        AirQualityHour(
          time: time[i],
          pm10: pm10[i],
          pm2p5: pm2p5[i],
          carbonMonoxide: carbonMonoxide[i],
          carbonDioxide: carbonDioxide[i],
          nitrogenDioxide: nitrogenDioxide[i],
          sulphurDioxide: sulphurDioxide[i],
          ozone: ozone[i],
          aerosolOpticalDepth: aerosolOpticalDepth[i],
          dust: dust[i],
          uvIndex: uvIndex[i],
          uvIndexClearSky: uvIndexClearSky[i],
          ammonia: ammonia[i],
          methane: methane[i],
          alderPollen: alderPollen[i],
          birchPollen: birchPollen[i],
          grassPollen: grassPollen[i],
          mugwortPollen: mugwortPollen[i],
          olivePollen: olivePollen[i],
          ragweedPollen: ragweedPollen[i],
          europeanAqi: europeanAqi[i],
          europeanAqiPm2p5: europeanAqiPm2p5[i],
          europeanAqiPm10: europeanAqiPm10[i],
          europeanAqiNitrogenDioxide: europeanAqiNitrogenDioxide[i],
          europeanAqiOzone: europeanAqiOzone[i],
          europeanAqiSulphurDioxide: europeanAqiSulphurDioxide[i],
        ),
      );
    }
    return dataPoints;
  }
}
