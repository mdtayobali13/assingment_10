import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_filter.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notices_notifier.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_filter_chip_widget.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticeFilterBarWidget extends ConsumerWidget {
  const NoticeFilterBarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(noticesProvider.select((s) => s.selectedFilter));
    final unreadCount = ref.watch(noticesProvider.select((s) => s.unreadCount));
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: context.noticeTheme.pageHorizontal,
        ),
        itemCount: NoticeFilter.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, index) =>
            _buildChip(ref, NoticeFilter.values[index], selected, unreadCount),
      ),
    );
  }

  Widget _buildChip(
    WidgetRef ref,
    NoticeFilter filter,
    NoticeFilter selected,
    int unreadCount,
  ) {
    return NoticeFilterChipWidget(
      label: filter.translationKey.tr(),
      badgeCount: filter == NoticeFilter.unread ? unreadCount : 0,
      isSelected: filter == selected,
      onTap: () => ref.read(noticesProvider.notifier).selectFilter(filter),
    );
  }
}
