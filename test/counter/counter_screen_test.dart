import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../lib/screen/counter/counter_screen.dart';

void main() {
  group('CounterScreen', () {
    testWidgets('初期値として0が表示される', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: CounterScreen(),
          ),
        ),
      );

      expect(find.text('0'), findsOneWidget);
      expect(find.text('Counter'), findsOneWidget);
    });

    testWidgets('画面をタップすると1が表示される', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: CounterScreen(),
          ),
        ),
      );

      // 初期値の確認
      expect(find.text('0'), findsOneWidget);

      // 画面をタップする
      await tester.tap(find.text('0'));

      // 画面を再描画する
      await tester.pump();

      // 更新後の表示を確認
      expect(find.text('1'), findsOneWidget);
      expect(find.text('0'), findsNothing);
    });
  });
}