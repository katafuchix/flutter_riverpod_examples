import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

// Dioのインスタンスを提供するProvider
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  return Dio();
}