part of 'weather_cubit.dart';

sealed class WeatherState extends Equatable {
  const WeatherState();

  @override
  List<Object> get props => [];
}

final class WeatherInitial extends WeatherState {}

final class WeatherLoading extends WeatherState {
  final int progress;

  const WeatherLoading({required this.progress});

  @override
  List<Object> get props => [progress];
}

final class WeatherLoaded extends WeatherState {
  final WeatherData weatherData;

  const WeatherLoaded({required this.weatherData});

  @override
  List<Object> get props => [weatherData];
}

final class WeatherError extends WeatherState {
  final String message;

  const WeatherError({required this.message});

  @override
  List<Object> get props => [message];
}
