class WeatherHour {
  final DateTime time;
  final double temperature2m;
  final int relativeHumidity2m;
  final double apparentTemperature;
  final double dewPoint2m;
  final int precipitationProbability;
  final double precipitation;
  final double rain;
  final double showers;
  final double snowfall;
  final double snowDepth;
  final double weatherCode;
  final double pressureMsl;
  final int cloudCover;
  final double surfacePressure;
  final int cloudCoverLow;
  final int cloudCoverMid;
  final int cloudCoverHigh;
  final int visibility;
  final double evapotranspiration;
  final double et0FaoEvapotranspiration;
  final double vapourPressureDeficit;
  final double windSpeed10m;
  final double windSpeed80m;
  final double windSpeed120m;
  final double windSpeed180m;
  final int windDirection10m;
  final int windDirection80m;
  final int windDirection120m;
  final int windDirection180m;
  final double windGusts10m;
  final int isDay;

  WeatherHour({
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
}
