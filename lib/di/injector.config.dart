// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:tm_2025_weather/cubit/air_quality_cubit.dart' as _i857;
import 'package:tm_2025_weather/cubit/auth_cubit.dart' as _i900;
import 'package:tm_2025_weather/cubit/config_cubit.dart' as _i200;
import 'package:tm_2025_weather/cubit/weather_cubit.dart' as _i799;
import 'package:tm_2025_weather/di/http_module.dart' as _i788;
import 'package:tm_2025_weather/services/air_quality_service.dart' as _i460;
import 'package:tm_2025_weather/services/auth_service.dart' as _i849;
import 'package:tm_2025_weather/services/weather_service.dart' as _i4;

const String _dev = 'dev';
const String _prod = 'prod';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final httpModule = _$HttpModule();
    gh.singleton<_i200.ConfigCubit>(() => _i200.ConfigCubit());
    gh.singleton<_i361.Dio>(() => httpModule.dio());
    gh.singleton<_i849.AuthService>(
      () => _i849.DevAuthService(),
      registerFor: {_dev},
    );
    gh.singleton<_i460.AirQualityService>(
      () => _i460.AirQualityService(dio: gh<_i361.Dio>()),
    );
    gh.singleton<_i4.WeatherService>(
      () => _i4.WeatherService(dio: gh<_i361.Dio>()),
    );
    gh.singleton<_i857.AirQualityCubit>(
      () => _i857.AirQualityCubit(
        airQualityService: gh<_i460.AirQualityService>(),
      ),
    );
    gh.singleton<_i849.AuthService>(
      () => _i849.ProdAuthService(),
      registerFor: {_prod},
    );
    gh.singleton<_i799.WeatherCubit>(
      () => _i799.WeatherCubit(weatherService: gh<_i4.WeatherService>()),
    );
    gh.singleton<_i900.AuthCubit>(
      () => _i900.AuthCubit(gh<_i849.AuthService>()),
    );
    return this;
  }
}

class _$HttpModule extends _i788.HttpModule {}
