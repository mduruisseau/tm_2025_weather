import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_hour.dart';
import 'package:tm_2025_weather/features/weather/presentation/widgets/weather_image.dart';

class WeatherHourDetail extends StatelessWidget {
  const WeatherHourDetail({super.key, required this.hour, this.dialog = false});

  final WeatherHour hour;
  final bool dialog;

  String getWeatherDescription(double code) {
    int wmoCode = code.toInt();
    if (wmoCode == 0) return "Ciel dégagé";
    if (wmoCode >= 1 && wmoCode <= 3) return "Partiellement nuageux";
    if (wmoCode == 45 || wmoCode == 48) return "Brouillard";
    if (wmoCode >= 51 && wmoCode <= 55) return "Bruine";
    if (wmoCode == 56 || wmoCode == 57) return "Bruine verglaçante";
    if (wmoCode >= 61 && wmoCode <= 65) return "Pluie";
    if (wmoCode == 66 || wmoCode == 67) return "Pluie verglaçante";
    if (wmoCode >= 71 && wmoCode <= 75) return "Chutes de neige";
    if (wmoCode == 77) return "Neige en grains";
    if (wmoCode >= 80 && wmoCode <= 82) return "Averses de pluie";
    if (wmoCode == 85 || wmoCode == 86) return "Averses de neige";
    if (wmoCode >= 95 && wmoCode <= 99) return "Orages";
    return "Météo inconnue";
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    var listView = ListView(
      shrinkWrap: true,
      children: [
        _DetailCard(
          title: "Température & Humidité",
          children: [
            _InfoRow(
              icon: Icons.thermostat,
              label: 'Température',
              value: '${hour.temperature2m.toStringAsFixed(1)}°C',
            ),
            _InfoRow(
              icon: Icons.person_outline,
              label: 'Ressenti',
              value: '${hour.apparentTemperature.round()}°C',
            ),
            _InfoRow(
              icon: Icons.water_drop_outlined,
              label: 'Humidité',
              value: '${hour.relativeHumidity2m}%',
            ),
            _InfoRow(
              icon: Icons.dew_point,
              label: 'Point de rosée',
              value: '${hour.dewPoint2m.round()}°C',
            ),
          ],
        ),
        _DetailCard(
          title: "Précipitations",
          children: [
            _InfoRow(
              icon: Icons.umbrella_outlined,
              label: 'Probabilité',
              value: '${hour.precipitationProbability}%',
            ),
            _InfoRow(
              icon: Icons.cloudy_snowing,
              label: 'Pluie',
              value: '${hour.rain} mm',
            ),
            _InfoRow(
              icon: Icons.ac_unit,
              label: 'Neige',
              value: '${hour.snowfall} cm',
            ),
          ],
        ),
        _DetailCard(
          title: "Vent",
          children: [
            _InfoRow(
              icon: Icons.air,
              label: 'Vitesse',
              value: '${hour.windSpeed10m.round()} km/h',
            ),
            _InfoRow(
              icon: Icons.waves,
              label: 'Rafales',
              value: '${hour.windGusts10m.round()} km/h',
            ),
            _InfoRow(
              icon: Icons.explore_outlined,
              label: 'Direction',
              value: '${hour.windDirection10m}°',
            ),
          ],
        ),
      ],
    );

    Widget content = listView;
    if (!dialog) {
      content = Expanded(child: listView);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              WeatherImage(weatherCode: hour.weatherCode, size: 80),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormat.Hm('fr_FR').format(hour.time),
                      style: textTheme.headlineMedium,
                    ),
                    Text(
                      getWeatherDescription(hour.weatherCode),
                      style: textTheme.titleMedium?.copyWith(
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${hour.temperature2m.round()}°C',
                style: textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 32),
        content,
      ],
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.title, required this.children});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0, left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.black54,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey.shade600),
          const SizedBox(width: 12),
          Text(label, style: Theme.of(context).textTheme.bodyLarge),
          const Spacer(),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
