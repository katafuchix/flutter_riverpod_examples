import 'package:flutter/material.dart';
import 'package:flutter_riverpod_examples/screen/cocktail_search/cocktail_search_screen.dart';
import 'package:flutter_riverpod_examples/screen/cocktail_search/repository/cocktail_repository_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import 'fake_cocktail_repository.dart';

// 必要なクラスのimportは省略

void main() {
  testWidgets('初期状態では検索ボタンが無効', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          cocktailRepositoryProvider.overrideWithValue(
            FakeCocktailRepository(),
          ),
        ],
        child: MaterialApp(
          builder: FlutterSmartDialog.init(),
          home: const CocktailSearchScreen(),
        ),
      ),
    );

    expect(find.text('キーワードを入力してください'), findsOneWidget);

    final button = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, '検索'),
    );

    expect(button.onPressed, isNull);
  });

  testWidgets('文字を入力すると検索ボタンが有効になる', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          cocktailRepositoryProvider.overrideWithValue(
            FakeCocktailRepository(),
          ),
        ],
        child: MaterialApp(
          builder: FlutterSmartDialog.init(),
          home: const CocktailSearchScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'Mojito');

    await tester.pump();

    final button = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, '検索'),
    );

    expect(button.onPressed, isNotNull);
  });

  testWidgets('検索結果が0件の場合の表示', (tester) async {
    final repository = FakeCocktailRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [cocktailRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          builder: FlutterSmartDialog.init(),
          home: const CocktailSearchScreen(),
        ),
      ),
    );

    // キーワードを入力
    await tester.enterText(find.byType(TextField), 'Unknown');

    await tester.pump();

    // 検索ボタンを押す
    await tester.tap(find.text('検索'));

    await tester.pumpAndSettle();

    // 検索結果の表示を確認
    expect(find.text('該当するカクテルがありません'), findsOneWidget);

    expect(repository.callCount, 1);
    expect(repository.lastSearchWord, 'Unknown');
  });
}
