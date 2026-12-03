import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'counter_view_model.g.dart';

@riverpod
class CounterViewModel extends _$CounterViewModel {
  @override
  int build() {
    // 初期値
    return 0;
  }

  void increment() {
    // 状態の更新
    state = state + 1;
  }
}