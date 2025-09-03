import 'package:dio/dio.dart';

import 'package:dio/dio.dart';

class DioClient {
  // 私有构造函数
  DioClient._();

  // 单例实例
  static final DioClient _instance = DioClient._();

  // Dio 实例
  static late final Dio _dio;

  // 获取 Dio 单例
  static Dio get instance => _dio;

  // 静态初始化方法
  static void init({
    required String baseUrl,
    Duration connectTimeout = const Duration(seconds: 10),
    Duration receiveTimeout = const Duration(seconds: 10),
    List<Interceptor>? interceptors,
  }) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: connectTimeout,
        receiveTimeout: receiveTimeout,
        contentType: 'application/json; charset=utf-8',
      ),
    );

    if (interceptors != null) {
      _dio.interceptors.addAll(interceptors);
    }

    // 可以在这里添加通用的拦截器，例如日志拦截器
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      requestHeader: true,
      responseHeader: false,
      error: true,
    ));
  }
}
