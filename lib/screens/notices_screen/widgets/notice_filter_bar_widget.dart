import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_filter.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/providers/notices_provider.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_filter_chip_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticeFilterBarWidget extends ConsumerWidget {
  const NoticeFilterBarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(noticesProvider.select((s) => s.selectedFilter));
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: NoticeFilter.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, index) => _buildChip(ref, NoticeFilter.values[index], selected),
      ),
    );
  }

  Widget _buildChip(WidgetRef ref, NoticeFilter filter, NoticeFilter selected) {
    return NoticeFilterChipWidget(
      label: filter.label,
      isSelected: filter == selected,
      onTap: () => ref.read(noticesProvider.notifier).selectFilter(filter),
    );
  }
}
