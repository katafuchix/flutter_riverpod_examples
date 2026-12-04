import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'cocktail_search_view_model.dart';
import '../../ui/async_value_view.dart';
import 'cocktail_search_word.dart';
import 'model/drink.dart';

class CocktailSearchScreen extends ConsumerStatefulWidget {
  const CocktailSearchScreen({super.key});

  @override
  ConsumerState<CocktailSearchScreen> createState() =>
      CocktailSearchPageState();
}

class CocktailSearchPageState
    extends ConsumerState<CocktailSearchScreen> {

  final FocusNode _focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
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
        title: const Text('Cocktail Search'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _searchTextField(),
                  const SizedBox(height: 10),
                  _searchButton(),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: AsyncValueView(
                  value: state,
                  onRetry: () {
                    final searchWord = ref.read(cocktailSearchWordProvider);

                    ref.read(cocktailSearchViewModelProvider.notifier)
                        .searchCocktail(searchWord.trim());
                  },
                  builder: (results) {
                    // 初期状態
                    if (results == null) {
                      return const Center(
                        child: Text('キーワードを入力してください'),
                      );
                    }

                    // 検索結果が0件
                    if (results.isEmpty) {
                      return const Center(
                        child: Text('該当するカクテルがありません'),
                      );
                    }

                    // 検索成功
                    return _buildListView(context, results, false);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 入力欄
  Widget _searchTextField() {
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
      onChanged: (value) {
        ref.read(cocktailSearchWordProvider.notifier)
            .update(value);
      },
      decoration: const InputDecoration(
        labelText: '検索キーワード',
        border: OutlineInputBorder(),
        isDense: true,
      ),
    );
  }

  // 検索ボタン
  Widget _searchButton() {
    final searchWord = ref.watch(cocktailSearchWordProvider);
    final state = ref.watch(cocktailSearchViewModelProvider);

    final isEnabled =
        searchWord.trim().isNotEmpty && !state.isLoading;
    return ElevatedButton(
      onPressed: isEnabled
          ? () {
        FocusScope.of(context).unfocus();

        ref.read(cocktailSearchViewModelProvider.notifier)
            .searchCocktail(searchWord.trim());
      }
          : null,
      child:state.isLoading
          ? const SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(strokeWidth: 2),
      )
          : const Text('検索'),
    );
  }
/*
こういう書き方もあり
@riverpod
bool isSearchButtonEnabled(Ref ref) {
  final searchWord = ref.watch(cocktailSearchWordProvider);
  final state = ref.watch(cocktailSearchViewModelProvider);

  return searchWord.trim().isNotEmpty && !state.isLoading;
}
 */
  // カクテルのリスト表示
  Widget _buildListView(
      BuildContext context, List<Drink> results, bool isLoadingMore) {
    return ListView.builder(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: results.length,
      itemBuilder: (context, index) {
        final item = results[index];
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
  }
}
