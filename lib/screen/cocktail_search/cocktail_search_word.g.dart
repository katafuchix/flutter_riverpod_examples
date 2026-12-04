// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cocktail_search_word.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CocktailSearchWord)
final cocktailSearchWordProvider = CocktailSearchWordProvider._();

final class CocktailSearchWordProvider
    extends $NotifierProvider<CocktailSearchWord, String> {
  CocktailSearchWordProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cocktailSearchWordProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cocktailSearchWordHash();

  @$internal
  @override
  CocktailSearchWord create() => CocktailSearchWord();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$cocktailSearchWordHash() =>
    r'43d1265f2191a3d74be879dc47a70a14e05874b3';

abstract class _$CocktailSearchWord extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
