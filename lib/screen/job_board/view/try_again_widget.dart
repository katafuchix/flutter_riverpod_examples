import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/locale_keys.dart';
import '../extensions/context_extension.dart';
import '../constants/app_constants.dart';
import '../job_board_view_model.dart';
import 'button_widget.dart';


class TryAgainWidget extends ConsumerStatefulWidget {
  final String message;

  const TryAgainWidget({
    super.key,
    required this.message,
  });

  @override
  ConsumerState<TryAgainWidget> createState() =>
      _TryAgainWidgetState();
}

class _TryAgainWidgetState extends ConsumerState<TryAgainWidget>  {
  
  @override
  Widget build(BuildContext context) {
    final message = widget.message;
    return Container(
        color: AppColors.white, // ここで背景色を指定
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message, style: context.textTheme.labelLarge),
            SizedBox(height: AppSpacing.spacingSmall.w),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ButtonWidget(
                  title: LocaleKeys.tryAgain,
                  onPressed: () => ref.invalidate(jobBoardViewModelProvider),
                  backgroundColor: AppColors.black,
                  useTimer: false,
                  textStyle: context.textTheme.bodyMedium
                      ?.copyWith(color: AppColors.white),
                ),
              ],
            ),
          ],
        ));
  }
}
