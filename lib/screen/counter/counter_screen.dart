import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'counter_view_model.dart';

// CounterScreen は省略できるがCubit版に合わせて書いておく
class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CounterPage();
  }
}

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 状態を監視する
    final state = ref.watch(counterViewModelProvider);

    return GestureDetector(
      onTap: () {
        // ViewModelのメソッドを実行する
        ref.read(counterViewModelProvider.notifier).increment();
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text("Counter"),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        body: Center(
          child: Text(
            '$state',
            style: const TextStyle(
              fontSize: 86.0,
            ),
          ),
        ),
      ),
    );
  }
}
