import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'model/drink.dart';
import 'repository/cocktail_repository_provider.dart';

part 'cocktail_search_view_model.g.dart';

@riverpod
class CocktailSearchViewModel extends _$CocktailSearchViewModel {

  @override
  FutureOr<List<Drink>?> build() {
    // 初期状態ではデータを取得しない
    return null;
    //return ref.read(cocktailRepositoryProvider).searchCocktail(searchWord: '');
  }

  Future<void> fetchCockatis({required String searchWord}) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() {
      return ref.read(cocktailRepositoryProvider).searchCocktail(searchWord: searchWord);
    });
  }
}