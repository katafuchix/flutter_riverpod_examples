import 'package:flutter_riverpod_examples/screen/cocktail_search/cocktail_search_view_model.dart';
import 'package:flutter_riverpod_examples/screen/cocktail_search/repository/cocktail_repository_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_examples/screen/cocktail_search/model/drink.dart';

import 'fake_cocktail_repository.dart';

final testDrinks = [
  Drink(
    idDrink: '11000',
    strDrink: 'Mojito',
    strDrinkThumb: 'https://example.com/mojito.jpg',
  ),
  Drink(
    idDrink: '11001',
    strDrink: 'Old Fashioned',
    strDrinkThumb: 'https://example.com/old.jpg',
  ),
];


void main() {
  group('CocktailSearchViewModel', () {
    late ProviderContainer container;
    late FakeCocktailRepository repository;

    setUp(() {
      repository = FakeCocktailRepository(
        drinks: testDrinks,
      );

      // ViewModel内の以下のコードがテスト用のRepositoryを参照するようになります
      container = ProviderContainer.test(
        overrides: [
          cocktailRepositoryProvider.overrideWithValue(
            repository,
          ),
        ],
      );

      // Providerの自動破棄を防ぐ
      container.listen(
        cocktailSearchViewModelProvider,
            (_, _) {},
      );
    });

    // 初期状態のテスト
    test('初期状態ではデータを取得しない', () {
      final state =
      container.read(cocktailSearchViewModelProvider);

      expect(state.hasValue, isTrue);
      expect(state.value, isNull);
      expect(repository.callCount, 0);
    });

    // 検索成功のテスト
    test('検索するとカクテル一覧が取得できる', () async {
      final viewModel = container.read(
        cocktailSearchViewModelProvider.notifier,
      );

      await viewModel.searchCocktail('Mojito');

      final state =
      container.read(cocktailSearchViewModelProvider);

      expect(state.hasValue, isTrue);
      expect(state.requireValue, testDrinks);
      expect(state.requireValue!.length, 2);
      expect(repository.callCount, 1);
      expect(repository.lastSearchWord, 'Mojito');
    });

    // エラーのテスト
    test('通信に失敗するとAsyncErrorになる', () async {
      repository.shouldFail = true;

      final viewModel = container.read(
        cocktailSearchViewModelProvider.notifier,
      );

      await viewModel.searchCocktail('Mojito');

      final state =
      container.read(cocktailSearchViewModelProvider);

      expect(state.hasError, isTrue);
      expect(state.isLoading, isFalse);
      expect(state.error, isA<Exception>());
    });

    // 再検索のテスト
    test('エラー発生後に再検索できる', () async {
      final viewModel = container.read(
        cocktailSearchViewModelProvider.notifier,
      );

      repository.shouldFail = true;

      await viewModel.searchCocktail('Mojito');

      expect(
        container.read(cocktailSearchViewModelProvider).hasError,
        isTrue,
      );

      repository.shouldFail = false;

      await viewModel.searchCocktail('Mojito');

      final state =
      container.read(cocktailSearchViewModelProvider);

      expect(state.hasValue, isTrue);
      expect(state.requireValue, testDrinks);
      expect(repository.callCount, 2);
    });
  });
}