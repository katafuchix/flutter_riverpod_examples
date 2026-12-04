// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductsViewModel)
final productsViewModelProvider = ProductsViewModelProvider._();

final class ProductsViewModelProvider
    extends $AsyncNotifierProvider<ProductsViewModel, List<Product>> {
  ProductsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productsViewModelHash();

  @$internal
  @override
  ProductsViewModel create() => ProductsViewModel();
}

String _$productsViewModelHash() => r'96d9578faa86a8ec5aee840158c130a1b73d7ee0';

abstract class _$ProductsViewModel extends $AsyncNotifier<List<Product>> {
  FutureOr<List<Product>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Product>>, List<Product>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Product>>, List<Product>>,
              AsyncValue<List<Product>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
