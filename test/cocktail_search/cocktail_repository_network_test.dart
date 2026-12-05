import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../lib/screen/cocktail_search/repository/cocktail_repository_impl.dart';

void main() {
  test('実際のAPIからMojitoを取得する', () async {
    final dio = Dio();
    addTearDown(() => dio.close());

    final repository = CocktailRepositoryImpl(dio);

    final drinks = await repository.searchCocktail(searchWord: 'Mojito');

    // 検索結果が空ではないこと
    expect(drinks, isNotEmpty);

    // Mojitoを含むカクテルが存在すること
    expect(
      drinks.any((drink) => drink.strDrink.toLowerCase().contains('mojito')),
      isTrue,
    );
  });
}
