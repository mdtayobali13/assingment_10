import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_model.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/providers/notices_provider.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/providers/notices_state.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_card_widget.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_empty_state_widget.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_error_state_widget.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_skeleton_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticeListViewWidget extends ConsumerWidget {
  const NoticeListViewWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesProvider);
    if (state.isLoading) return const NoticeSkeletonListWidget();
    if (state.hasError) return _buildErrorState(ref, state);
    return RefreshIndicator(
      color: AppColors.instance.primary,
      backgroundColor: AppColors.instance.cardSurface,
      onRefresh: () => ref.read(noticesProvider.notifier).refresh(),
      child: _buildListBody(ref, state),
    );
  }

  Widget _buildErrorState(WidgetRef ref, NoticesState state) {
    return NoticeErrorStateWidget(
      title: state.errorMessage ?? "Couldn't load notices",
      onRetry: () => ref.read(noticesProvider.notifier).retry(),
    );
  }

  Widget _buildListBody(WidgetRef ref, NoticesState state) {
    final notices = state.filteredNotices;
    if (notices.isEmpty) return const NoticeEmptyStateWidget();
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(18, 2, 18, 24),
      itemCount: notices.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (_, index) => _buildCard(ref, notices[index], state.isExpanded(notices[index].id)),
    );
  }

  Widget _buildCard(WidgetRef ref, NoticeModel notice, bool isExpanded) {
    return NoticeCardWidget(
      notice: notice,
      isExpanded: isExpanded,
      onTap: () => ref.read(noticesProvider.notifier).toggleExpand(notice.id),
    );
  }
}
