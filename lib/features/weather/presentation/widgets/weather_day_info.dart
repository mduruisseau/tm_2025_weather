import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_data.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_day.dart';
import 'package:tm_2025_weather/features/weather/presentation/pages/weather_day_details.dart';
import 'package:tm_2025_weather/features/weather/presentation/widgets/weather_image.dart';

class WeatherDayInfo extends StatelessWidget {
  const WeatherDayInfo({
    super.key,
    required this.weatherData,
    required this.weatherDay,
  });

  final WeatherData weatherData;
  final WeatherDay weatherDay;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final formattedDate = DateFormat.MMMMEEEEd('fr_FR').format(weatherDay.time);

    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: ExpansionTile(
          leading: Hero(
            tag: 'wd_image_${weatherDay.time}',
            child: WeatherImage(weatherCode: weatherDay.weatherCode),
          ),
          title: Text(
            formattedDate,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            'Min: ${weatherDay.temperature2mMin}°C / Max: ${weatherDay.temperature2mMax}°C',
          ),
          trailing: IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => WeatherDayDetailWidget(
                    weatherData: weatherData,
                    weatherDay: weatherDay,
                  ),
                ),
              );
            },
            icon: Icon(Icons.open_in_new),
          ),
          children: [
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Column(
                children: [
                  _buildDetailRow(
                    context,
                    icon: Icons.thermostat_auto,
                    label: 'Température ressentie',
                    value:
                        '${weatherDay.apparentTemperatureMin.round()}°C / ${weatherDay.apparentTemperatureMax.round()}°C',
                  ),
                  _buildDetailRow(
                    context,
                    icon: Icons.water_drop_outlined,
                    label:
                        'Précipitations (${weatherDay.precipitationProbabilityMax}%)',
                    value: '${weatherDay.precipitationSum} mm',
                  ),
                  _buildDetailRow(
                    context,
                    icon: Icons.air,
                    label: 'Vent',
                    value: '${weatherDay.windSpeed10mMax.round()} km/h',
                  ),
                  _buildDetailRow(
                    context,
                    icon: Icons.wb_sunny_outlined,
                    label: 'Lever du soleil',
                    value: DateFormat.Hm('fr_FR').format(weatherDay.sunrise),
                  ),
                  _buildDetailRow(
                    context,
                    icon: Icons.nightlight_outlined,
                    label: 'Coucher du soleil',
                    value: DateFormat.Hm('fr_FR').format(weatherDay.sunset),
                  ),
                  _buildDetailRow(
                    context,
                    icon: Icons.flare_outlined,
                    label: 'Indice UV Max',
                    value: '${weatherDay.uvIndexMax.round()}',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 12),
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          const Spacer(),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
