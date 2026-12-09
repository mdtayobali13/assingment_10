import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_model.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/providers/notices_provider.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/utils/notice_snackbar_helper.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_card_content_widget.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_icon_badge_widget.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_new_badge_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticeCardHeaderWidget extends ConsumerWidget {
  const NoticeCardHeaderWidget({super.key, required this.notice});

  final NoticeModel notice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        NoticeIconBadgeWidget(icon: notice.category.icon, isHighlighted: notice.isUnread),
        const SizedBox(width: 14),
        Expanded(child: NoticeCardContentWidget(notice: notice)),
        if (notice.isUnread) ...[const SizedBox(width: 10), _buildNewBadge(context, ref)],
      ],
    );
  }

  Widget _buildNewBadge(BuildContext context, WidgetRef ref) {
    return NoticeNewBadgeWidget(
      onTap: () => NoticeSnackbarHelper.showMarkReadError(
        context,
        onRetry: () => ref.read(noticesProvider.notifier).markAsRead(notice.id),
      ),
    );
  }
}
