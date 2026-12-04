import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import 'model/product.dart';
import 'products_view_model.dart';
import '../../ui/async_value_view.dart';

class ProductsScreen extends ConsumerStatefulWidget {
  const ProductsScreen({super.key});

  @override
  ConsumerState<ProductsScreen> createState() =>
      _ProductsScreenState();
}

class _ProductsScreenState extends ConsumerState<ProductsScreen> {
  @override
  void initState() {
    super.initState();

    // ref.listenManual() などの初期化処理
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(productsViewModelProvider);

    // 初回からSmartDialogを表示
    ref.listenManual(
      productsViewModelProvider,
          (previous, next) {
        if (previous?.isLoading == next.isLoading) {
          return;
        }

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!context.mounted) return;

          if (ref.read(productsViewModelProvider).isLoading) {
            SmartDialog.showLoading(msg: '検索中...');
          } else {
            SmartDialog.dismiss(status: SmartStatus.loading);
          }
        });
      },
      fireImmediately: true, // Listenerを登録した時点で、現在のProviderの状態が通知されます。
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: AsyncValueView<List<Product>>(
        value: items,
        onRetry: () => ref.invalidate(productsViewModelProvider),
        builder: (items) {
          return RefreshIndicator(
            onRefresh: () =>
                ref.refresh(productsViewModelProvider.future),
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return ProductWidget(data: items[index]);
              },
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    SmartDialog.dismiss(status: SmartStatus.loading);
    super.dispose();
  }
}

class ProductWidget extends StatelessWidget {
  const ProductWidget({super.key, required this.data});

  final Product data;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title:
      Text(data.title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data.category,
            style: const TextStyle(
                fontStyle: FontStyle.italic, color: Colors.blue),
          ),
          const SizedBox(height: 4),
          Text('${data.description.substring(0, 70)}...'),
        ],
      ),
      trailing: Text(
        '\$${data.price?.toStringAsFixed(2) ?? 'N/A'}',
        style: const TextStyle(
          color: Colors.blue,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}
