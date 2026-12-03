import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import 'user_view_model.dart';
import '../../ui/async_value_view.dart';

class UserScreen extends ConsumerWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(userViewModelProvider);

    ref.listen(userViewModelProvider, (previous, next) {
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
        title: const Text("Users"),
        backgroundColor:
        Theme.of(context).colorScheme.inversePrimary,
      ),
      body: AsyncValueView(
        value: state,
        onRetry: () =>
            ref.read(userViewModelProvider.notifier).fetchUsers(),
        builder: (users) {
          if (users == null) {
            return Center(
              child: ElevatedButton(
                onPressed: () =>
                    ref.read(userViewModelProvider.notifier)
                        .fetchUsers(),
                child: const Text('Get Users'),
              ),
            );
          }

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(users[index].name),
                subtitle: Text(users[index].email),
              );
            },
          );
        },
      ),
    );
  }
}

/*
class UserScreen extends ConsumerWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(userViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ユーザー一覧'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: AsyncValueView(
        value: users,
        onRetry: () => ref.invalidate(userViewModelProvider),
        builder: (items) {
          return RefreshIndicator(
            onRefresh: () =>
                ref.refresh(userViewModelProvider.future),
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final user = items[index];

                return ListTile(
                  title: Text(user.name),
                  subtitle: Text(user.email),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
 */