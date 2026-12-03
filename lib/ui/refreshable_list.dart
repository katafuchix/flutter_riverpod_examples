import 'package:flutter/material.dart';

import 'global_snack_bar.dart';

/// 引っ張って更新できる区切り線つきの一覧。
class RefreshableList extends StatelessWidget {
  const RefreshableList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    required this.onRefresh,
    this.footer,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Future<void> Function() onRefresh;

  /// 一覧の末尾に追加する行。
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final footer = this.footer;
    return RefreshIndicator(
      onRefresh: () async {
        try {
          await onRefresh();
        } catch (_) {
          GlobalSnackBar.show('更新に失敗しました');
        }
      },
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 20),
        physics: const AlwaysScrollableScrollPhysics(), // データが少なく画面全体が埋まっていない場合でも、引っ張って更新可能
        itemCount: itemCount + (footer == null ? 0 : 1),
        itemBuilder: (context, index) {
          if (index == itemCount) return footer!;
          return Column(
            children: [itemBuilder(context, index), const Divider(height: 1)],
          );
        },
      ),
    );
  }
}
