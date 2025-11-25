import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@module
abstract class HttpModule {
  @Singleton(env: [Environment.dev])
  Dio get devDio {
    final dio = Dio();
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    return dio;
  }

  @Singleton(env: [Environment.prod])
  Dio get prodDio => Dio();
}
