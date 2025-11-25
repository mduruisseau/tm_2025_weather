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
import 'package:tm_2025_weather/core/di/http_module.dart' as _i922;
import 'package:tm_2025_weather/core/presentation/cubit/config_cubit.dart'
    as _i121;
import 'package:tm_2025_weather/features/air_quality/data/air_quality_service.dart'
    as _i955;
import 'package:tm_2025_weather/features/air_quality/presentation/cubit/air_quality_cubit.dart'
    as _i962;
import 'package:tm_2025_weather/features/auth/data/auth_service.dart' as _i944;
import 'package:tm_2025_weather/features/auth/presentation/cubit/auth_cubit.dart'
    as _i177;
import 'package:tm_2025_weather/features/weather/data/weather_service.dart'
    as _i228;
import 'package:tm_2025_weather/features/weather/presentation/cubit/weather_cubit.dart'
    as _i49;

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
    gh.singleton<_i121.ConfigCubit>(() => _i121.ConfigCubit());
    gh.singleton<_i361.Dio>(() => httpModule.devDio, registerFor: {_dev});
    gh.singleton<_i944.AuthService>(
      () => _i944.DevAuthService(),
      registerFor: {_dev},
    );
    gh.singleton<_i944.AuthService>(
      () => _i944.ProdAuthService(),
      registerFor: {_prod},
    );
    gh.singleton<_i361.Dio>(() => httpModule.prodDio, registerFor: {_prod});
    gh.singleton<_i177.AuthCubit>(
      () => _i177.AuthCubit(gh<_i944.AuthService>()),
    );
    gh.singleton<_i955.AirQualityService>(
      () => _i955.AirQualityService(dio: gh<_i361.Dio>()),
    );
    gh.singleton<_i228.WeatherService>(
      () => _i228.WeatherService(dio: gh<_i361.Dio>()),
    );
    gh.singleton<_i49.WeatherCubit>(
      () => _i49.WeatherCubit(weatherService: gh<_i228.WeatherService>()),
    );
    gh.singleton<_i962.AirQualityCubit>(
      () => _i962.AirQualityCubit(
        airQualityService: gh<_i955.AirQualityService>(),
      ),
    );
    return this;
  }
}

class _$HttpModule extends _i922.HttpModule {}
