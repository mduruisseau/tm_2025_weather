class AirQualityHour {
  final DateTime time;
  final double pm10;
  final double pm2p5;
  final double carbonMonoxide;
  final double carbonDioxide;
  final double nitrogenDioxide;
  final double sulphurDioxide;
  final double ozone;
  final double aerosolOpticalDepth;
  final double dust;
  final double uvIndex;
  final double uvIndexClearSky;
  final double ammonia;
  final double methane;
  final double alderPollen;
  final double birchPollen;
  final double grassPollen;
  final double mugwortPollen;
  final double olivePollen;
  final double ragweedPollen;
  final double europeanAqi;
  final double europeanAqiPm2p5;
  final double europeanAqiPm10;
  final double europeanAqiNitrogenDioxide;
  final double europeanAqiOzone;
  final double europeanAqiSulphurDioxide;

  const AirQualityHour({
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
}
