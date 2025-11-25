import 'package:tm_2025_weather/features/weather/data/models/weather_hour.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_hourly.dart';

extension WeatherHourlyConverter on WeatherHourly {
  List<WeatherHour> toWeatherHourList() {
    List<WeatherHour> result = [];

    for (int i = 0; i < time.length; i++) {
      result.add(
        WeatherHour(
          time: time[i],
          temperature2m: temperature2m[i],
          relativeHumidity2m: relativeHumidity2m[i],
          apparentTemperature: apparentTemperature[i],
          dewPoint2m: dewPoint2m[i],
          precipitationProbability: precipitationProbability[i],
          precipitation: precipitation[i],
          rain: rain[i],
          showers: showers[i],
          snowfall: snowfall[i],
          snowDepth: snowDepth[i],
          weatherCode: weatherCode[i],
          pressureMsl: pressureMsl[i],
          cloudCover: cloudCover[i],
          surfacePressure: surfacePressure[i],
          cloudCoverLow: cloudCoverLow[i],
          cloudCoverMid: cloudCoverMid[i],
          cloudCoverHigh: cloudCoverHigh[i],
          visibility: visibility[i],
          evapotranspiration: evapotranspiration[i],
          et0FaoEvapotranspiration: et0FaoEvapotranspiration[i],
          vapourPressureDeficit: vapourPressureDeficit[i],
          windSpeed10m: windSpeed10m[i],
          windSpeed80m: windSpeed80m[i],
          windSpeed120m: windSpeed120m[i],
          windSpeed180m: windSpeed180m[i],
          windDirection10m: windDirection10m[i],
          windDirection80m: windDirection80m[i],
          windDirection120m: windDirection120m[i],
          windDirection180m: windDirection180m[i],
          windGusts10m: windGusts10m[i],
          isDay: isDay[i],
        ),
      );
    }

    return result;
  }
}
