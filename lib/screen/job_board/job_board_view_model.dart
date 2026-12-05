import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'model/job.dart';
import 'repository/job_repository_provider.dart';

part 'job_board_view_model.g.dart';

@riverpod
class JobBoardViewModel extends _$JobBoardViewModel {

  @override
  Future<List<Job>> build() => ref.read(jobRepositoryProvider).getJobs();

  // ステータス変更
  void changeTypeOfJob(int id, JobType type) {
    if (!state.hasValue) return;

    // 1. 現在のリストを取得
    final currentJobs = state.requireValue;

    // 2. 新しいリストを生成
    final updatedJobs = currentJobs.map((job) {
      if (job.id == id) {
        return job.copyWith(jobType: type);
      }
      return job;
    }).toList();

    // 3. stateを更新
    state = AsyncData(updatedJobs);

    /*
    state = AsyncData(
      state.requireValue.map((job) {
      return job.id == id
          ? job.copyWith(jobType: type)
          : job;
        }).toList(),
    );
     */
  }
}