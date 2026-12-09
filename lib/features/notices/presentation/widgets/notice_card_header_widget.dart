import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notices_notifier.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/utils/notice_category_ui_extension.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/utils/notice_snackbar_helper.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_card_content_widget.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_icon_badge_widget.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_new_badge_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticeCardHeaderWidget extends ConsumerWidget {
  const NoticeCardHeaderWidget({super.key, required this.notice});

  final NoticeEntity notice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        NoticeIconBadgeWidget(
          icon: notice.category.icon,
          isHighlighted: notice.isUnread,
        ),
        const SizedBox(width: 14),
        Expanded(child: NoticeCardContentWidget(notice: notice)),
        if (notice.isUnread) ...[
          const SizedBox(width: 10),
          _buildNewBadge(context, ref),
        ],
      ],
    );
  }

  Widget _buildNewBadge(BuildContext context, WidgetRef ref) {
    return NoticeNewBadgeWidget(onTap: () => _handleMarkRead(context, ref));
  }

  Future<void> _handleMarkRead(BuildContext context, WidgetRef ref) async {
    final success = await ref
        .read(noticesProvider.notifier)
        .markAsRead(notice.id);
    if (!success && context.mounted) {
      NoticeSnackbarHelper.showMarkReadError(
        context,
        onRetry: () => _handleMarkRead(context, ref),
      );
    }
  }
}
