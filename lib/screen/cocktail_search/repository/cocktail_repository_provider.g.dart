// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cocktail_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cocktailRepository)
final cocktailRepositoryProvider = CocktailRepositoryProvider._();

final class CocktailRepositoryProvider
    extends
        $FunctionalProvider<
          CocktailRepository,
          CocktailRepository,
          CocktailRepository
        >
    with $Provider<CocktailRepository> {
  CocktailRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cocktailRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cocktailRepositoryHash();

  @$internal
  @override
  $ProviderElement<CocktailRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CocktailRepository create(Ref ref) {
    return cocktailRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CocktailRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CocktailRepository>(value),
    );
  }
}

String _$cocktailRepositoryHash() =>
    r'f5d41308db0ddcf76c6cd5d98b063902a2117010';
