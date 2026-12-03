/// 次ページの開始位置。
///
/// 中身はRepositoryだけが知っている。ViewModelは受け取って返すだけなので、
/// UI層はFirestoreの型に依存しない。
abstract interface class PageCursor {}

/// ページ単位の取得結果。
class Paged<T> {
  const Paged(this.items, {this.nextCursor});

  final List<T> items;

  /// 次のページがない場合は null。
  final PageCursor? nextCursor;
}
