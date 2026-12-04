import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

// Dioのインスタンスを提供するProvider
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  if (kDebugMode) {
    return Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ))
      ..interceptors.add(LogInterceptor(responseBody: false));
  }
  return Dio();
}