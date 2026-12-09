import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notices_notifier.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notices_state.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/utils/notice_snackbar_helper.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_card_widget.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_empty_state_widget.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_error_state_widget.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_skeleton_list_widget.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticeListViewWidget extends ConsumerWidget {
  const NoticeListViewWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesProvider);
    if (state.isLoading) return const NoticeSkeletonListWidget();
    if (state.hasError) {
      return NoticeErrorStateWidget(
        onRetry: () => ref.read(noticesProvider.notifier).retry(),
      );
    }
    final theme = context.noticeTheme;
    return RefreshIndicator(
      color: theme.primary,
      backgroundColor: theme.cardSurface,
      onRefresh: () => ref.read(noticesProvider.notifier).refresh(),
      child: _buildListBody(context, ref, state),
    );
  }

  Widget _buildListBody(
    BuildContext context,
    WidgetRef ref,
    NoticesState state,
  ) {
    final notices = state.filteredNotices;
    if (notices.isEmpty) {
      return NoticeEmptyStateWidget(isUnreadFilter: state.isUnreadFilter);
    }
    final theme = context.noticeTheme;
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        theme.pageHorizontal,
        2,
        theme.pageHorizontal,
        24,
      ),
      itemCount: notices.length,
      separatorBuilder: (_, _) => SizedBox(height: theme.cardGap),
      itemBuilder: (_, index) => _buildCard(
        context,
        ref,
        notices[index],
        state.isExpanded(notices[index].id),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    WidgetRef ref,
    NoticeEntity notice,
    bool isExpanded,
  ) {
    return NoticeCardWidget(
      notice: notice,
      isExpanded: isExpanded,
      onTap: () => _handleCardTap(context, ref, notice.id),
    );
  }

  Future<void> _handleCardTap(
    BuildContext context,
    WidgetRef ref,
    String noticeId,
  ) async {
    final success = await ref
        .read(noticesProvider.notifier)
        .toggleExpand(noticeId);
    if (!success && context.mounted) {
      NoticeSnackbarHelper.showMarkReadError(
        context,
        onRetry: () => _retrySingleRead(context, ref, noticeId),
      );
    }
  }

  Future<void> _retrySingleRead(
    BuildContext context,
    WidgetRef ref,
    String noticeId,
  ) async {
    final success = await ref
        .read(noticesProvider.notifier)
        .markAsRead(noticeId);
    if (!success && context.mounted) {
      NoticeSnackbarHelper.showMarkReadError(
        context,
        onRetry: () => _retrySingleRead(context, ref, noticeId),
      );
    }
  }
}
