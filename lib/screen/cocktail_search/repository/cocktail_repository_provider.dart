import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/dio_provider.dart';
import 'cocktail_repository.dart';
import 'cocktail_repository_impl.dart';

part 'cocktail_repository_provider.g.dart';

// RepositoryのProviderを定義
@riverpod
CocktailRepository cocktailRepository(Ref ref) {
  final dio = ref.watch(dioProvider);

  return CocktailRepositoryImpl(dio);
}