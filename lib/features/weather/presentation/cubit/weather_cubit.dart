import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tm_2025_weather/features/weather/data/models/weather_data.dart';
import 'package:tm_2025_weather/features/weather/data/weather_service.dart';

part 'weather_state.dart';

@singleton
class WeatherCubit extends Cubit<WeatherState> {
  final WeatherService weatherService;

  WeatherCubit({required this.weatherService}) : super(WeatherInitial());

  void fetchWeather({
    required String latString,
    required String lngString,
  }) async {
    emit(WeatherLoading(progress: 0));
    await Future.delayed(const Duration(seconds: 2));

    try {
      double lat = double.parse(latString);
      emit(WeatherLoading(progress: 33));
      await Future.delayed(const Duration(seconds: 1));

      double lng = double.parse(lngString);
      emit(WeatherLoading(progress: 66));
      await Future.delayed(const Duration(seconds: 1));

      final data = await weatherService.fetchWeather(lat: lat, lng: lng);
      emit(WeatherLoading(progress: 99));
      await Future.delayed(const Duration(seconds: 1));

      emit(WeatherLoaded(weatherData: data));
    } catch (e) {
      emit(WeatherError(message: e.toString()));
    }
  }

  void reset() {
    emit(WeatherInitial());
  }

  @override
  void onChange(Change<WeatherState> change) {
    super.onChange(change);
    print(change);
  }
}
