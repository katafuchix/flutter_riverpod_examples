// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cocktail_search_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CocktailSearchViewModel)
final cocktailSearchViewModelProvider = CocktailSearchViewModelProvider._();

final class CocktailSearchViewModelProvider
    extends $AsyncNotifierProvider<CocktailSearchViewModel, List<Drink>?> {
  CocktailSearchViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cocktailSearchViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cocktailSearchViewModelHash();

  @$internal
  @override
  CocktailSearchViewModel create() => CocktailSearchViewModel();
}

String _$cocktailSearchViewModelHash() =>
    r'85fa4e72d9f712fff38da06ca3c6a26e12216d52';

abstract class _$CocktailSearchViewModel extends $AsyncNotifier<List<Drink>?> {
  FutureOr<List<Drink>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Drink>?>, List<Drink>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Drink>?>, List<Drink>?>,
              AsyncValue<List<Drink>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
