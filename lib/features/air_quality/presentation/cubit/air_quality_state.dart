part of 'air_quality_cubit.dart';

sealed class AirQualityState extends Equatable {
  const AirQualityState();

  @override
  List<Object> get props => [];
}

final class AirQualityInitial extends AirQualityState {}

final class AirQualityLoading extends AirQualityState {}

final class AirQualityLoaded extends AirQualityState {
  final AirQualityData airQualityData;

  const AirQualityLoaded({required this.airQualityData});

  @override
  List<Object> get props => [airQualityData];
}

final class AirQualityError extends AirQualityState {
  final String message;

  const AirQualityError({required this.message});

  @override
  List<Object> get props => [message];
}
