import 'package:flutter/material.dart';
import 'package:tm_2025_weather/models/weather_data.dart';
import 'package:tm_2025_weather/services/weather_service.dart';
import 'package:tm_2025_weather/views/widgets/coord_form_field.dart';
import 'package:tm_2025_weather/views/widgets/error_widget.dart';
import 'package:tm_2025_weather/views/widgets/loading_widget.dart';
import 'package:tm_2025_weather/views/widgets/weather_current_info.dart';
import 'package:tm_2025_weather/views/widgets/weather_day_info.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _MainAppState();
}

class _MainAppState extends State<WeatherHome> {
  WeatherData? weatherData;
  bool isLoading = false;

  bool isError = false;
  String? error;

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
    Widget child = Padding(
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
    Widget? action = IconButton(onPressed: reset, icon: Icon(Icons.close));

    if (isLoading) {
      child = const LoadingWidget();
      action = null;
    } else if (isError) {
      child = ErrorMessageWidget(error: error!);
    } else if (weatherData != null) {
      child = Column(
        children: [
          WeatherCurrentInfo(currentWeather: weatherData!.current),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: const Divider(),
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                final weatherDay = weatherData!.getDayByIndex(index);
                return WeatherDayInfo(weatherDay: weatherDay);
              },
              itemCount: weatherData!.daily.time.length,
            ),
          ),
        ],
      );
    } else {
      action = null;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Météo'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        leading: action,
      ),
      body: Center(child: child),
    );
  }

  void fetchWeather() async {
    setState(() {
      isLoading = true;
    });

    try {
      double lat = double.parse(_latitudeCtrl.text);
      double lng = double.parse(_longitudeCtrl.text);

      final data = await WeatherService().fetchWeather(lat: lat, lng: lng);

      setState(() {
        weatherData = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        isError = true;
        error = e.toString();
      });
    }
  }

  void reset() {
    setState(() {
      weatherData = null;
      isLoading = false;
      isError = false;
      error = null;
    });
  }
}
