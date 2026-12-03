import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'model/user.dart';
import 'repository/user_repository_provider.dart';

part 'user_view_model.g.dart';

@riverpod
class UserViewModel extends _$UserViewModel {
  /*
  @override
  Future<List<User>> build() =>
      ref.watch(userRepositoryProvider).getUsers();
  */
  @override
  FutureOr<List<User>?> build() {
    // 初期状態ではデータを取得しない
    return null;
  }

  Future<void> fetchUsers() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() {
      return ref.read(userRepositoryProvider).getUsers();
    });
  }
}