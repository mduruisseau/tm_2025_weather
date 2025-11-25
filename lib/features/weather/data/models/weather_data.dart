import 'package:json_annotation/json_annotation.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_current.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_daily.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_day.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_hour.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_hourly.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_hourly_converter.dart';

part 'weather_data.g.dart';

@JsonSerializable()
class WeatherData {
  final double latitude;
  final double longitude;
  final String timezone;

  final WeatherCurrent current;
  final WeatherDaily daily;
  final WeatherHourly hourly;

  WeatherData({
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.current,
    required this.daily,
    required this.hourly,
  });

  WeatherDay getDayByIndex(int index) {
    final DateTime targetDate = daily.time[index];

    final List<WeatherHour> hoursForDay = hourly
        .toWeatherHourList()
        .where(
          (hour) =>
              hour.time.year == targetDate.year &&
              hour.time.month == targetDate.month &&
              hour.time.day == targetDate.day,
        )
        .toList();

    return WeatherDay(
      time: daily.time[index],
      weatherCode: daily.weatherCode[index],
      temperature2mMax: daily.temperature2mMax[index],
      temperature2mMin: daily.temperature2mMin[index],
      apparentTemperatureMax: daily.apparentTemperatureMax[index],
      apparentTemperatureMin: daily.apparentTemperatureMin[index],
      sunset: daily.sunset[index],
      sunrise: daily.sunrise[index],
      daylightDuration: daily.daylightDuration[index],
      uvIndexMax: daily.uvIndexMax[index],
      sunshineDuration: daily.sunshineDuration[index],
      uvIndexClearSkyMax: daily.uvIndexClearSkyMax[index],
      rainSum: daily.rainSum[index],
      showersSum: daily.showersSum[index],
      snowfallSum: daily.snowfallSum[index],
      precipitationSum: daily.precipitationSum[index],
      precipitationHours: daily.precipitationHours[index],
      precipitationProbabilityMax: daily.precipitationProbabilityMax[index],
      windSpeed10mMax: daily.windSpeed10mMax[index],
      windGusts10mMax: daily.windGusts10mMax[index],
      windDirection10mDominant: daily.windDirection10mDominant[index],
      shortwaveRadiationSum: daily.shortwaveRadiationSum[index],
      et0FaoEvapotranspiration: daily.et0FaoEvapotranspiration[index],
      hours: hoursForDay,
    );
  }

  factory WeatherData.fromJson(Map<String, dynamic> json) =>
      _$WeatherDataFromJson(json);

  Map<String, dynamic> toJson() => _$WeatherDataToJson(this);
}
