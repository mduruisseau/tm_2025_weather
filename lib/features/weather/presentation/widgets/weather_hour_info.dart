import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_hour.dart';
import 'package:tm_2025_weather/features/weather/presentation/pages/weather_hour_details.dart';
import 'package:tm_2025_weather/features/weather/presentation/widgets/weather_image.dart';

class WeatherHourInfo extends StatelessWidget {
  const WeatherHourInfo({super.key, required this.hour});
  final WeatherHour hour;

  @override
  Widget build(BuildContext context) {
    final bool isDayTime = hour.isDay == 1;

    final Color backgroundColor = isDayTime
        ? Colors.grey.shade100
        : Colors.blueGrey.shade800;
    final Color textColor = isDayTime ? Colors.black87 : Colors.white;
    final Color secondaryTextColor = isDayTime
        ? Colors.black54
        : Colors.white70;
    final Color borderColor = isDayTime
        ? Colors.grey.shade300
        : Colors.blueGrey.shade600;
    final Color iconColor = isDayTime ? Colors.grey.shade600 : Colors.white70;
    final Color precipIconColor = isDayTime
        ? Colors.blue.shade300
        : Colors.blue.shade200;

    final textTheme = Theme.of(context).textTheme;
    final BorderRadius borderRadius = BorderRadius.circular(12);

    return Material(
      color: backgroundColor,
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: () {
          showHourDetailModal(context, hour);
        },
        child: Container(
          width: 80,
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4),
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(color: borderColor, width: 1),
            color: Colors.transparent,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                DateFormat.Hm('fr_FR').format(hour.time),
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              WeatherImage(weatherCode: hour.weatherCode, size: 35),
              Text(
                '${hour.temperature2m.round()}°',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.air, size: 12, color: iconColor),
                  const SizedBox(width: 2),
                  Text(
                    '${hour.windSpeed10m.round()}',
                    style: textTheme.bodySmall?.copyWith(
                      color: secondaryTextColor,
                    ),
                  ),
                ],
              ),
              if (hour.precipitationProbability > 0)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.water_drop, size: 12, color: precipIconColor),
                    const SizedBox(width: 2),
                    Text(
                      '${hour.precipitationProbability}%',
                      style: textTheme.bodySmall?.copyWith(
                        color: secondaryTextColor,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  void showHourDetailModal(BuildContext context, WeatherHour hour) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      showDragHandle: true,
      builder: (context) => WeatherHourDetail(hour: hour),
    );

    // showDialog(
    //   context: context,
    //   builder: (BuildContext context) {
    //     return Dialog(
    //       shape: RoundedRectangleBorder(
    //         borderRadius: BorderRadius.circular(20),
    //       ),
    //       child: Padding(
    //         padding: const EdgeInsets.symmetric(vertical: 16.0),
    //         child: WeatherHourDetail(hour: hour, dialog: true),
    //       ),
    //     );
    //   },
    // );

    // Navigator.of(context).push(
    //   MaterialPageRoute<void>(
    //     builder: (context) => Scaffold(
    //       appBar: AppBar(
    //         title: Text("Détails"),
    //         backgroundColor: Theme.of(context).colorScheme.primary,
    //         foregroundColor: Theme.of(context).colorScheme.onPrimary,
    //       ),
    //       body: Padding(
    //         padding: const EdgeInsets.symmetric(vertical: 16.0),
    //         child: WeatherHourDetail(hour: hour, dialog: true),
    //       ),
    //     ),
    //   ),
    // );
  }
}
