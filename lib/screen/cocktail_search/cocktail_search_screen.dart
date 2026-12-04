import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'cocktail_search_view_model.dart';
import '../../ui/async_value_view.dart';

class CocktailSearchScreen extends ConsumerWidget {
  const CocktailSearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(cocktailSearchViewModelProvider);

    ref.listen(cocktailSearchViewModelProvider, (previous, next) {
      if (previous?.isLoading == next.isLoading) {
        return;
      }

      if (next.isLoading) {
        SmartDialog.showLoading(msg: '検索中...');
      } else {
        SmartDialog.dismiss(status: SmartStatus.loading);
      }
    });

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Cocktails"),
        backgroundColor:
        Theme.of(context).colorScheme.inversePrimary,
      ),
      body: AsyncValueView(
        value: state,
        onRetry: () =>    {},
            //ref.read(cocktailSearchViewModelProvider.notifier).fetchCockatis(searchWord: searchWord),
        builder: (drinks) {
          if (drinks == null) {
            return Center(
              child: ElevatedButton(
                onPressed: () =>
                    ref.read(cocktailSearchViewModelProvider.notifier)
                        .fetchCockatis(searchWord: ''),
                child: const Text('Get Users'),
              ),
            );
          }

          return ListView.builder(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            itemCount: drinks.length,
            itemBuilder: (context, index) {
              final item = drinks[index];
              return ListTile(
                leading: CircleAvatar(
                    child: CachedNetworkImage(
                      imageUrl: item.strDrinkThumb,
                      fit: BoxFit.cover,
                      // ロード中はこの Widget を「出し続ける」
                      placeholder: (context, url) => Container(
                        color: Colors.grey[200],
                        child: const Center(
                            child: const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.grey,
                              ),
                            )),
                      ),
                      errorWidget: (context, url, error) => const Icon(Icons.error),
                    )),
                title: Text(item.strDrink),
              );
            },
          );
        },
      ),
    );
  }

  // 入力欄
  Widget _searchTextField() {
    final cubit = context.read<CocktailSearchCubit>();
    return TextField(
      focusNode: _focusNode,
      onTap: () {
        setState(() => _focusNode.canRequestFocus = true);
        _focusNode.requestFocus();
      },
      onTapOutside: (_) {
        _focusNode.unfocus();
        setState(() => _focusNode.canRequestFocus = false);
      },
      onChanged: (value) => cubit.setSearchWord(value),
      decoration: const InputDecoration(
        labelText: '検索キーワード',
        border: OutlineInputBorder(),
        isDense: true,
      ),
    );
  }

  // 検索ボタン
  Widget _searchButton(Ref ref) {
    final state = ref.watch(cocktailSearchViewModelProvider);
    return ElevatedButton(
      onPressed: null,
      child:state.isLoading
          ? const SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(strokeWidth: 2),
      )
          : const Text('検索'),
    );
  }
}
