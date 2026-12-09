import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notices_notifier.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/utils/notice_snackbar_helper.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MarkAllReadButtonWidget extends ConsumerWidget {
  const MarkAllReadButtonWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasUnread = ref.watch(noticesProvider.select((s) => s.hasUnread));
    return GestureDetector(
      onTap: hasUnread ? () => _handleTap(context, ref) : null,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        child: _buildLabel(context, hasUnread),
      ),
    );
  }

  Future<void> _handleTap(BuildContext context, WidgetRef ref) async {
    final success = await ref.read(noticesProvider.notifier).markAllRead();
    if (!success && context.mounted) {
      NoticeSnackbarHelper.showMarkReadError(
        context,
        onRetry: () => _handleTap(context, ref),
      );
    }
  }

  Widget _buildLabel(BuildContext context, bool hasUnread) {
    final theme = context.noticeTheme;
    return Text(
      'notices.mark_all_read'.tr(),
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        color: hasUnread ? theme.primary : theme.mutedAction,
      ),
    );
  }
}
