import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/dio_provider.dart';
import 'weather_repository.dart';
import 'weather_repository_impl.dart';

part 'weather_repository_provider.g.dart';

// RepositoryのProviderを定義
@riverpod
WeatherRepository weatherRepository(Ref ref) {
  final dio = ref.watch(dioProvider);

  return WeatherRepositoryImpl();
}