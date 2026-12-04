import 'package:result_dart/result_dart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'model/product.dart';
import 'repository/products_repository_provider.dart';

part 'products_view_model.g.dart';

@riverpod
class ProductsViewModel extends _$ProductsViewModel {
  @override
  Future<List<Product>> build() async {
    // ViewModel側でエラーを一元にする
    final result =
    await ref.watch(productsRepositoryProvider).getProducts();
    return result.getOrThrow();
    /*
    return result.fold(
          (items) => items,
          (error) => throw error,
    );
     */
  }
}
