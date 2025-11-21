part of 'config_cubit.dart';

sealed class ConfigState extends Equatable {
  final Config config;

  const ConfigState({required this.config});

  @override
  List<Object> get props => [config];
}

final class ConfigLoaded extends ConfigState {
  const ConfigLoaded({required super.config});
}
