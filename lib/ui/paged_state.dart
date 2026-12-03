import 'package:freezed_annotation/freezed_annotation.dart';

import '../model/paged.dart';

part 'paged_state.freezed.dart';

/// ページングする一覧画面の状態。
@freezed
abstract class PagedState<T> with _$PagedState<T> {
  const PagedState._();

  const factory PagedState({
    required List<T> items,
    PageCursor? nextCursor,
    @Default(false) bool isLoadingMore,
    Object? loadMoreError,
  }) = _PagedState<T>;

  factory PagedState.firstPage(Paged<T> page) =>
      PagedState(items: page.items, nextCursor: page.nextCursor);

  bool get hasMore => nextCursor != null;
}
