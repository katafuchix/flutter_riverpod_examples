import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/dio_provider.dart';
import 'user_repository.dart';
import 'user_repository_impl.dart';

part 'user_repository_provider.g.dart';

// RepositoryのProviderを定義
@riverpod
UserRepository userRepository(Ref ref) {
  final dio = ref.watch(dioProvider);

  return UserRepositoryImpl(dio);
}