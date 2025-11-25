import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tm_2025_weather/features/air_quality/data/air_quality_service.dart';
import 'package:tm_2025_weather/features/air_quality/data/models/air_quality_data.dart';

part 'air_quality_state.dart';

@singleton
class AirQualityCubit extends Cubit<AirQualityState> {
  final AirQualityService airQualityService;

  AirQualityCubit({required this.airQualityService})
    : super(AirQualityInitial());

  void fetchAirQuality({
    required double lat,
    required double lng,
    required String day,
  }) async {
    emit(AirQualityLoading());

    await Future.delayed(const Duration(seconds: 1));

    try {
      final data = await airQualityService.fetchAirQuality(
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
