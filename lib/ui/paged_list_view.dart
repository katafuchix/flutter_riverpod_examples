import 'package:flutter/material.dart';

import 'paged_state.dart';
import 'refreshable_list.dart';

/// 末尾まで表示すると次のページを読み込む一覧。
class PagedListView<T> extends StatelessWidget {
  const PagedListView({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onLoadMore,
    required this.itemBuilder,
  });

  final PagedState<T> state;
  final Future<void> Function() onRefresh;
  final VoidCallback onLoadMore;
  final Widget Function(BuildContext context, T item) itemBuilder;

  @override
  Widget build(BuildContext context) {
    return RefreshableList(
      itemCount: state.items.length,
      onRefresh: onRefresh,
      footer: _footer(),
      itemBuilder: (context, index) {
        // 失敗した後は、再試行ボタンが押されるまで自動では読み込まない
        if (index == state.items.length - 1 &&
            state.hasMore &&
            !state.isLoadingMore &&
            state.loadMoreError == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) onLoadMore();
          });
        }
        return itemBuilder(context, state.items[index]);
      },
    );
  }

  Widget? _footer() {
    if (state.isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (state.loadMoreError != null) {
      return Center(
        child: TextButton(onPressed: onLoadMore, child: const Text('続きを再読み込み')),
      );
    }
    return null;
  }
}
