import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tm_2025_weather/models/air_quality/air_quality_data.dart';
import 'package:tm_2025_weather/services/air_quality_service.dart';

part 'air_quality_state.dart';

class AirQualityCubit extends Cubit<AirQualityState> {
  final AirQualityService _airQualityService;

  AirQualityCubit({AirQualityService? airQualityService})
    : _airQualityService = airQualityService ?? AirQualityService(),
      super(AirQualityInitial());

  void fetchAirQuality({
    required double lat,
    required double lng,
    required String day,
  }) async {
    emit(AirQualityLoading());

    await Future.delayed(const Duration(seconds: 1));

    try {
      final data = await _airQualityService.fetchWeather(
        lat: lat,
        lng: lng,
        day: day,
      );

      await Future.delayed(const Duration(seconds: 1));

      emit(AirQualityLoaded(airQualityData: data));
    } catch (e) {
      emit(AirQualityError(message: e.toString()));
    }
  }
}
