import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../model/paged.dart';
import 'paged_state.dart';

/// 追加読み込みの共通処理。
mixin PagedNotifier<T> on $AsyncNotifier<PagedState<T>> {
  Future<Paged<T>> fetchPage(PageCursor? cursor);

  Future<PagedState<T>> fetchFirstPage() async =>
      PagedState.firstPage(await fetchPage(null));

  Future<void> loadMore() async {
    // 初回読み込み中や再読み込み中は何もしない
    if (state.isLoading) return;
    final current = state.value;
    if (current == null || !current.hasMore || current.isLoadingMore) return;

    // 再読み込みや破棄が起きると、この ref は mounted でなくなる
    final requestRef = ref;
    state = AsyncData(
      current.copyWith(isLoadingMore: true, loadMoreError: null),
    );

    try {
      final page = await fetchPage(current.nextCursor);
      if (!requestRef.mounted) return; // 古い結果は捨てる
      state = AsyncData(
        PagedState(
          items: [...current.items, ...page.items],
          nextCursor: page.nextCursor,
        ),
      );
    } catch (error) {
      if (!requestRef.mounted) return;
      state = AsyncData(
        current.copyWith(isLoadingMore: false, loadMoreError: error),
      );
    }
  }
}
