import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/providers/notices_provider.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/utils/notice_snackbar_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MarkAllReadButtonWidget extends ConsumerWidget {
  const MarkAllReadButtonWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasUnread = ref.watch(noticesProvider.select((s) => s.hasUnread));
    return GestureDetector(
      onTap: () => _handleTap(context, ref),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        child: _buildLabel(hasUnread),
      ),
    );
  }

  void _handleTap(BuildContext context, WidgetRef ref) {
    NoticeSnackbarHelper.showMarkReadError(
      context,
      onRetry: () => ref.read(noticesProvider.notifier).markAllRead(),
    );
  }

  Widget _buildLabel(bool hasUnread) {
    final colors = AppColors.instance;
    return Text(
      'Mark all read',
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        color: hasUnread ? colors.primary : colors.mutedAction,
      ),
    );
  }
}
