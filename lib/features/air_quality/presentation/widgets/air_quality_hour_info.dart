import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tm_2025_weather/features/air_quality/data/models/air_quality_hour.dart';

class AirQualityHourInfo extends StatelessWidget {
  const AirQualityHourInfo({super.key, required this.hour});
  final AirQualityHour hour;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = Colors.grey.shade100;
    final Color textColor = Colors.black87;
    final Color secondaryTextColor = Colors.black54;
    final Color borderColor = Colors.grey.shade300;

    final textTheme = Theme.of(context).textTheme;
    final BorderRadius borderRadius = BorderRadius.circular(12);

    return Material(
      color: backgroundColor,
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: () {
          // TODO: show details modal
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4),
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(color: borderColor, width: 1),
            color: Colors.transparent,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                DateFormat.Hm('fr_FR').format(hour.time),
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  '${hour.europeanAqi.round()} AQI',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _buildAirQualityRow(
                icon: Icons.blur_on,
                label: 'PM2.5:',
                value: '${hour.pm2p5.round()} µg/m³',
                secondaryTextColor: secondaryTextColor,
                textTheme: textTheme,
              ),
              const SizedBox(height: 4),
              _buildAirQualityRow(
                icon: Icons.grain,
                label: 'PM10:',
                value: '${hour.pm10.round()} µg/m³',
                secondaryTextColor: secondaryTextColor,
                textTheme: textTheme,
              ),
              const SizedBox(height: 4),
              _buildAirQualityRow(
                icon: Icons.landscape,
                label: 'Dust:',
                value: '${hour.dust.round()} µg/m³',
                secondaryTextColor: secondaryTextColor,
                textTheme: textTheme,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAirQualityRow({
    required IconData icon,
    required String label,
    required String value,
    required Color secondaryTextColor,
    required TextTheme textTheme,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: secondaryTextColor),
        const SizedBox(width: 4),
        SizedBox(
          width: 45,
          child: Text(
            label,
            style: textTheme.bodySmall?.copyWith(color: secondaryTextColor),
          ),
        ),
        Text(
          value,
          style: textTheme.bodySmall?.copyWith(color: secondaryTextColor),
        ),
      ],
    );
  }
}
