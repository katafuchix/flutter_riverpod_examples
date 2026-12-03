// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserViewModel)
final userViewModelProvider = UserViewModelProvider._();

final class UserViewModelProvider
    extends $AsyncNotifierProvider<UserViewModel, List<User>?> {
  UserViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userViewModelHash();

  @$internal
  @override
  UserViewModel create() => UserViewModel();
}

String _$userViewModelHash() => r'047341c978a5ce2ecc0bc0ec693f8b9e3f5e1568';

abstract class _$UserViewModel extends $AsyncNotifier<List<User>?> {
  FutureOr<List<User>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<User>?>, List<User>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<User>?>, List<User>?>,
              AsyncValue<List<User>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
