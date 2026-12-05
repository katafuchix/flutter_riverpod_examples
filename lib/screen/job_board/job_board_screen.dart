import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_examples/screen/job_board/job_board_view_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../ui/async_value_view.dart';
import 'constants/app_constants.dart';
import 'model/job.dart';
import 'constants/locale_keys.dart';
import 'view/jobs_view.dart';

class JobBoardScreen extends ConsumerStatefulWidget {
  const JobBoardScreen({super.key});

  @override
  ConsumerState<JobBoardScreen> createState() =>
      _JobBoardScreenState();
}

class _JobBoardScreenState extends ConsumerState<JobBoardScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    _tabController = TabController(vsync: this, length: 2);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(jobBoardViewModelProvider);

    return Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: const Text("Job Board"),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        body:
        AsyncValueView<List<Job>>(
          value: items,
          onRetry: () => ref.invalidate(jobBoardViewModelProvider),
          builder: (items) {
            return Column(
              children: [
                TabBar(
                  controller: _tabController,
                  labelColor: AppColors.black,
                  unselectedLabelColor: AppColors.black.withValues(alpha: 0.5),
                  //labelStyle: context.textTheme.bodyLarge,
                  labelStyle: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                  //unselectedLabelStyle: context.textTheme.bodyLarge,
                  unselectedLabelStyle: const TextStyle(fontSize: 16),
                  padding: EdgeInsets.only(top: AppSpacing.spacingMedium.h),
                  //indicatorColor: AppColors.black,
                  indicator: const BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                          width: 0,
                          color: Colors.white,
                        )),
                  ),
                  labelPadding:
                  EdgeInsets.only(bottom: AppSpacing.spacingMedium.h),
                  tabs: const [
                    Text(LocaleKeys.jobs),
                    Text(LocaleKeys.acceptedJobs),
                  ],
                ),
                Expanded(
                  child: Container(
                      color: AppColors.white,
                      child: TabBarView(
                          controller: _tabController,
                          children: [
                            JobsView(
                                key: UniqueKey(),
                                jobs: items
                                    .where((element) =>
                                element.jobType == JobType.normal)
                                    .toList()),
                            JobsView(
                                key: UniqueKey(),
                                isAccepted: true,
                                jobs: items
                                    .where((element) =>
                                element.jobType == JobType.accepted)
                                    .toList()),
                          ],
                        ),),
                ),
              ],
            );
          },
        ),
    );
  }
}
