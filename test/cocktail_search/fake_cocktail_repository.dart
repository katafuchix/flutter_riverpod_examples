
import 'package:flutter_riverpod_examples/screen/cocktail_search/model/drink.dart';
import 'package:flutter_riverpod_examples/screen/cocktail_search/repository/cocktail_repository.dart';

/*
コンストラクタの引数によって、検索結果を切り替えられるようにしています。

// 検索成功
FakeCocktailRepository(drinks: testDrinks);

// 検索結果0件
FakeCocktailRepository();

// ネットワークエラー
FakeCocktailRepository(shouldFail: true);

また、callCount と lastSearchWord を用意しておくことで、Repositoryの呼び出し回数や検索キーワードもテストできます。

今回はMockitoやMocktailなどの追加ライブラリを使用せず、通常のDartクラスでテスト用のRepositoryを実装します。
 */
class FakeCocktailRepository implements CocktailRepository {
  FakeCocktailRepository({
    this.drinks = const [],
    this.shouldFail = false,
  });

  final List<Drink> drinks;
  bool shouldFail;

  int callCount = 0;
  String? lastSearchWord;

  @override
  Future<List<Drink>> searchCocktail({
    required String searchWord,
  }) async {
    callCount++;
    lastSearchWord = searchWord;

    if (shouldFail) {
      throw Exception('Network Error');
    }

    return drinks;
  }
}

