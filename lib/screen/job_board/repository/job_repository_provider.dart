import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/dio_provider.dart';
import 'job_repository.dart';
import 'job_repository_impl.dart';

part 'job_repository_provider.g.dart';

// RepositoryのProviderを定義
@riverpod
JobRepository jobRepository(Ref ref) {
  final dio = ref.watch(dioProvider);

  return JobRepositoryImpl(dio);
}