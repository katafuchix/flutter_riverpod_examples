import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/dio_provider.dart';
import 'products_repository.dart';
import 'products_repository_impl.dart';

part 'products_repository_provider.g.dart';

// RepositoryのProviderを定義
@riverpod
ProductsRepository productsRepository(Ref ref) {
  final dio = ref.watch(dioProvider);

  return ProductsRepositoryImpl(dio);
}