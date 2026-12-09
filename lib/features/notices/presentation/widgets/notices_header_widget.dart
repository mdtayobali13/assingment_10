import 'package:assingment_ten_minutes/features/notices/presentation/providers/notices_notifier.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/mark_all_read_button_widget.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notices_title_widget.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticesHeaderWidget extends ConsumerWidget {
  const NoticesHeaderWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showAction = ref.watch(
      noticesProvider.select(
        (s) => !s.isLoading && !s.hasError && s.notices.isNotEmpty,
      ),
    );
    final h = context.noticeTheme.pageHorizontal;
    return Padding(
      padding: EdgeInsets.fromLTRB(h, 24, h, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const NoticesTitleWidget(),
          if (showAction) const MarkAllReadButtonWidget(),
        ],
      ),
    );
  }
}
