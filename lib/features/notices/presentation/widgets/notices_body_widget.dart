import 'package:assingment_ten_minutes/features/notices/presentation/providers/notices_notifier.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_filter_bar_widget.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_list_view_widget.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notices_header_widget.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticesBodyWidget extends ConsumerWidget {
  const NoticesBodyWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showFilters = ref.watch(
      noticesProvider.select(
        (s) => s.isLoading || (!s.hasError && s.notices.isNotEmpty),
      ),
    );
    final theme = context.noticeTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const NoticesHeaderWidget(),
        if (showFilters) ...[
          SizedBox(height: theme.sectionGap),
          const NoticeFilterBarWidget(),
          SizedBox(height: theme.listTopGap),
        ],
        const Expanded(child: NoticeListViewWidget()),
      ],
    );
  }
}
