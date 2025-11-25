import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:tm_2025_weather/core/presentation/cubit/config_cubit.dart';
import 'package:tm_2025_weather/features/weather/presentation/cubit/weather_cubit.dart';
import 'package:tm_2025_weather/features/weather/presentation/widgets/coord_form_field.dart';
import 'package:tm_2025_weather/core/presentation/widgets/error_widget.dart';
import 'package:tm_2025_weather/core/presentation/widgets/loading_widget.dart';
import 'package:tm_2025_weather/features/weather/presentation/widgets/weather_current_info.dart';
import 'package:tm_2025_weather/features/weather/presentation/widgets/weather_day_info.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _MainAppState();
}

class _MainAppState extends State<WeatherHome> {
  final _latitudeCtrl = TextEditingController(text: "50.6");
  final _longitudeCtrl = TextEditingController(text: "3.13");

  bool isLatValid = true;
  bool isLngValid = true;

  @override
  void initState() {
    _latitudeCtrl.addListener(() {
      bool valid = true;
      try {
        double.parse(_latitudeCtrl.text);
      } catch (_) {
        valid = false;
      }

      setState(() {
        isLatValid = valid;
      });
    });

    _longitudeCtrl.addListener(() {
      bool valid = true;
      try {
        double.parse(_longitudeCtrl.text);
      } catch (_) {
        valid = false;
      }

      setState(() {
        isLngValid = valid;
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Météo'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Center(
        child: BlocConsumer<WeatherCubit, WeatherState>(
          listener: (context, state) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();

            if (state is WeatherLoading) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Chargement à ${state.progress}%'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            } else if (state is WeatherLoaded) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Données chargées avec succès'),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is WeatherInitial) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: CoordFormField(
                            controller: _latitudeCtrl,
                            label: 'Latitude',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: CoordFormField(
                            controller: _longitudeCtrl,
                            label: 'Longitude',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: isLatValid && isLngValid ? fetchWeather : null,
                      child: Text("Charger"),
                    ),
                  ],
                ),
              );
            } else if (state is WeatherLoading) {
              return const LoadingWidget();
            } else if (state is WeatherLoaded) {
              final weatherData = state.weatherData;

              return Column(
                children: [
                  WeatherCurrentInfo(currentWeather: weatherData.current),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: const Divider(),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        final weatherDay = weatherData.getDayByIndex(index);
                        return WeatherDayInfo(
                          weatherData: weatherData,
                          weatherDay: weatherDay,
                        );
                      },
                      itemCount: weatherData.daily.time.length,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton.icon(
                      onPressed: reset,
                      icon: Icon(Icons.close),
                      label: Text('Retour'),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        GetIt.instance<ConfigCubit>().randomizeColor();
                      },
                      icon: Icon(Icons.refresh),
                      label: Text('Randomize color'),
                    ),
                  ),
                ],
              );
            } else if (state is WeatherError) {
              return ErrorMessageWidget(error: state.message);
            }

            return const Placeholder();
          },
        ),
      ),
    );
  }

  void fetchWeather() {
    final weatherCubit = context.read<WeatherCubit>();

    weatherCubit.fetchWeather(
      latString: _latitudeCtrl.text,
      lngString: _longitudeCtrl.text,
    );
  }

  void reset() {
    final weatherCubit = GetIt.instance<WeatherCubit>();

    weatherCubit.reset();
  }
}
