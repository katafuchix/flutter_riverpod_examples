import 'package:dio/dio.dart';
import '../model/drink.dart';
import '../model/search_result.dart';

import '../model/search_result_error.dart';
import 'cocktail_repository.dart';

class CocktailRepositoryImpl implements CocktailRepository {
  final Dio _dio;

  CocktailRepositoryImpl(this._dio);

  @override
  Future<List<Drink>> searchCocktail({required String searchWord}) async {
    // DioはデフォルトでHTTPステータスコードが正常範囲（200〜299）以外の場合に DioException を発生させる。
    // Dioのエラーは例外として呼び出し元に伝え、Riverpodが AsyncError として管理するという仕組み。
    // Dioがパラメーターのエンコードを行うので、自分で Uri.encodeComponent() を実行する必要はありません。
    final response = await _dio.get(
      'https://www.thecocktaildb.com/api/json/v1/1/search.php',
      queryParameters: {
        's': searchWord,
      },
    );

    return switch (response.data) {
      Map<String, dynamic> data =>
      SearchResult.fromJson(data).drinks,
      final data =>
      throw SearchResultError.fromJson(data),
    };
  }
}
