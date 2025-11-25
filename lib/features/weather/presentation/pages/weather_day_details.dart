import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:tm_2025_weather/features/air_quality/presentation/cubit/air_quality_cubit.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_data.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_day.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_hour.dart';
import 'package:tm_2025_weather/features/air_quality/presentation/widgets/air_quality_hour_info.dart';
import 'package:tm_2025_weather/features/weather/presentation/widgets/weather_hour_info.dart';
import 'package:tm_2025_weather/features/weather/presentation/widgets/weather_image.dart';

class WeatherDayDetailWidget extends StatelessWidget {
  const WeatherDayDetailWidget({
    super.key,
    required this.weatherData,
    required this.weatherDay,
  });

  final WeatherData weatherData;
  final WeatherDay weatherDay;

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat.MMMMEEEEd('fr_FR').format(weatherDay.time);
    final airQualityCubit = GetIt.instance<AirQualityCubit>();

    return Scaffold(
      appBar: AppBar(
        title: Text(formattedDate),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: BlocProvider.value(
        value: airQualityCubit
          ..fetchAirQuality(
            lat: weatherData.latitude,
            lng: weatherData.longitude,
            day: DateFormat('yyyy-MM-dd').format(weatherDay.time),
          ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _MainInfoSection(weatherDay: weatherDay),
              const SizedBox(height: 24),
              _HourlyForecastSection(hours: weatherDay.hours),
              _AirQualitySection(),
              _DetailCard(
                title: "Températures",
                children: [
                  _InfoTile(
                    icon: Icons.thermostat,
                    label: "Min / Max",
                    value:
                        "${weatherDay.temperature2mMin.round()}° / ${weatherDay.temperature2mMax.round()}°C",
                  ),
                  _InfoTile(
                    icon: Icons.person_outline,
                    label: "Ressenti Min / Max",
                    value:
                        "${weatherDay.apparentTemperatureMin.round()}° / ${weatherDay.apparentTemperatureMax.round()}°C",
                  ),
                ],
              ),
              _DetailCard(
                title: "Précipitations",
                children: [
                  _InfoTile(
                    icon: Icons.umbrella_outlined,
                    label: "Probabilité max",
                    value: "${weatherDay.precipitationProbabilityMax}%",
                  ),
                  _InfoTile(
                    icon: Icons.water_drop_outlined,
                    label: "Cumul total",
                    value: "${weatherDay.precipitationSum} mm",
                  ),
                  _InfoTile(
                    icon: Icons.timer_outlined,
                    label: "Heures de pluie",
                    value: "${weatherDay.precipitationHours} h",
                  ),
                ],
              ),
              _DetailCard(
                title: "Soleil & UV",
                children: [
                  _InfoTile(
                    icon: Icons.wb_sunny_outlined,
                    label: "Lever",
                    value: DateFormat.Hm('fr_FR').format(weatherDay.sunrise),
                  ),
                  _InfoTile(
                    icon: Icons.nightlight_round,
                    label: "Coucher",
                    value: DateFormat.Hm('fr_FR').format(weatherDay.sunset),
                  ),
                  _InfoTile(
                    icon: Icons.timer,
                    label: "Durée du jour",
                    value:
                        "${(weatherDay.daylightDuration / 3600).toStringAsFixed(1)} h",
                  ),
                  _InfoTile(
                    icon: Icons.flare_outlined,
                    label: "Indice UV Max",
                    value: "${weatherDay.uvIndexMax.round()}",
                  ),
                ],
              ),
              _DetailCard(
                title: "Vent",
                children: [
                  _InfoTile(
                    icon: Icons.air,
                    label: "Vitesse max",
                    value: "${weatherDay.windSpeed10mMax.round()} km/h",
                  ),
                  _InfoTile(
                    icon: Icons.waves,
                    label: "Rafales max",
                    value: "${weatherDay.windGusts10mMax.round()} km/h",
                  ),
                  _InfoTile(
                    icon: Icons.explore_outlined,
                    label: "Direction",
                    value: "${weatherDay.windDirection10mDominant}°",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MainInfoSection extends StatelessWidget {
  const _MainInfoSection({required this.weatherDay});
  final WeatherDay weatherDay;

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
    return Column(
      children: [
        Hero(
          tag: 'wd_image_${weatherDay.time}',
          child: WeatherImage(weatherCode: weatherDay.weatherCode, size: 200),
        ),
        const SizedBox(height: 8),
        Text(
          "${weatherDay.temperature2mMax.round()}°C",
          style: textTheme.displayLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        Text(
          getWeatherDescription(weatherDay.weatherCode),
          style: textTheme.headlineSmall?.copyWith(color: Colors.black54),
        ),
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
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title.toUpperCase(),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
            const Divider(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 22, color: Colors.black54),
          const SizedBox(width: 16),
          Text(label, style: textTheme.bodyLarge),
          const Spacer(),
          Text(
            value,
            style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _HourlyForecastSection extends StatelessWidget {
  const _HourlyForecastSection({required this.hours});
  final List<WeatherHour> hours;

  @override
  Widget build(BuildContext context) {
    return _DetailCard(
      title: "Prévisions par heure",
      children: [
        SizedBox(
          height: 138,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: hours.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: WeatherHourInfo(hour: hours[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _AirQualitySection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AirQualityCubit, AirQualityState>(
      builder: (context, state) {
        if (state is AirQualityLoading) {
          return const _DetailCard(
            title: "Qualité de l'air",
            children: [Center(child: CircularProgressIndicator())],
          );
        } else if (state is AirQualityError) {
          return _DetailCard(
            title: "Qualité de l'air",
            children: [
              Text(
                state.message,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge!.copyWith(color: Colors.red),
              ),
            ],
          );
        } else if (state is AirQualityLoaded) {
          final hours = state.airQualityData.hourly.toAirQualityHourList();

          return _DetailCard(
            title: "Qualité de l'air",
            children: [
              SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: hours.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: AirQualityHourInfo(hour: hours[index]),
                    );
                  },
                ),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
