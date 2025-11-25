import 'package:json_annotation/json_annotation.dart';
import 'package:tm_2025_weather/features/air_quality/data/models/air_quality_hourly.dart';

part 'air_quality_data.g.dart';

@JsonSerializable()
class AirQualityData {
  final double latitude;
  final double longitude;
  final String timezone;

  final AirQualityHourly hourly;

  AirQualityData({
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.hourly,
  });

  factory AirQualityData.fromJson(Map<String, dynamic> json) =>
      _$AirQualityDataFromJson(json);

  Map<String, dynamic> toJson() => _$AirQualityDataToJson(this);
}
