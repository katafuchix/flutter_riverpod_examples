import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_examples/screen/job_board/job_board_view_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_constants.dart';
import '../model/job.dart';
import 'job_view.dart';
import 'no_job_widget.dart';


class JobsView extends ConsumerStatefulWidget {
  const JobsView({super.key, this.isAccepted = false, this.jobs = const []});
  
  final bool isAccepted;
  final List<Job> jobs;
  
  @override
  ConsumerState<JobsView> createState() =>
      _JobsViewState();
}

class _JobsViewState extends ConsumerState<JobsView>  {
  
  @override
  Widget build(BuildContext context) {
    final jobs = widget.jobs;
    final isAccepted = widget.isAccepted;
    final notifier = ref.read(jobBoardViewModelProvider.notifier);
    return Container(
      padding: EdgeInsets.all(AppSpacing.spacingMedium.h),
      color: AppColors.white,
      child: jobs.isEmpty
          ? const NoJobWidget()
          : RefreshIndicator(
              onRefresh: () async {
              },
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    for (int index = 0; index < jobs.length; index++)
                      JobWidget(
                        key: ValueKey<int>(jobs[index].id),
                        job: jobs[index],
                        showButtons: !isAccepted,
                        primaryAction: () => notifier.changeTypeOfJob(
                            jobs[index].id, JobType.accepted),
                        secondaryAction: () => notifier.changeTypeOfJob(
                            jobs[index].id, JobType.rejected),
                      )
                  ],
                ),
              ),
            ),
    );
  }
}
