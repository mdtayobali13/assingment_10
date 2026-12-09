import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_error_snackbar_widget.dart';
import 'package:flutter/material.dart';

class NoticeSnackbarHelper {
  NoticeSnackbarHelper._();

  static void showMarkReadError(BuildContext context, {required VoidCallback onRetry}) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(_buildSnackBar(messenger, onRetry));
  }

  static SnackBar _buildSnackBar(ScaffoldMessengerState messenger, VoidCallback onRetry) {
    return SnackBar(
      elevation: 0,
      backgroundColor: AppColors.instance.transparent,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 4),
      padding: EdgeInsets.zero,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 18),
      content: NoticeErrorSnackbarWidget(
        message: "Couldn't mark as read",
        onRetry: () {
          messenger.hideCurrentSnackBar();
          onRetry();
        },
      ),
    );
  }
}
