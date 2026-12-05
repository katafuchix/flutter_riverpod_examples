import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../lib/screen/counter/counter_view_model.dart';

void main() {
  group('CounterViewModel', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();

      // Providerの自動破棄を防ぐ
      container.listen(
        counterViewModelProvider,
            (_, _) {},
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('初期値が0であること', () {
      final state = container.read(counterViewModelProvider);

      expect(state, 0);
    });

    test('incrementで1増えること', () {
      final viewModel =
      container.read(counterViewModelProvider.notifier);

      viewModel.increment();

      expect(container.read(counterViewModelProvider), 1);
    });

    test('incrementを3回実行すると3になること', () {
      final viewModel =
      container.read(counterViewModelProvider.notifier);

      viewModel.increment();
      viewModel.increment();
      viewModel.increment();

      expect(container.read(counterViewModelProvider), 3);
    });
  });
}