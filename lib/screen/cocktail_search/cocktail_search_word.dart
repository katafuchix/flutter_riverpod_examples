import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cocktail_search_word.g.dart';

@riverpod
class CocktailSearchWord extends _$CocktailSearchWord {
  @override
  String build() => '';

  void update(String value) {
    state = value;
  }

  void clear() {
    state = '';
  }
}