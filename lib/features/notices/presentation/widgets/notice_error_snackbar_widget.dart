import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:flutter/material.dart';

class NoticeErrorSnackbarWidget extends StatelessWidget {
  const NoticeErrorSnackbarWidget({
    super.key,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = context.noticeTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: _buildDecoration(theme),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, size: 20, color: theme.error),
          const SizedBox(width: 12),
          Expanded(child: _buildMessage(theme)),
          const SizedBox(width: 12),
          _buildRetryButton(theme),
        ],
      ),
    );
  }

  BoxDecoration _buildDecoration(NoticeThemeExtension theme) {
    return BoxDecoration(
      color: theme.snackbarBackground,
      borderRadius: BorderRadius.circular(theme.cardRadius),
      boxShadow: [
        BoxShadow(
          color: theme.cardShadow,
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }

  Widget _buildMessage(NoticeThemeExtension theme) {
    return Text(
      message,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 13.5,
        fontWeight: FontWeight.w500,
        color: theme.snackbarText,
      ),
    );
  }

  Widget _buildRetryButton(NoticeThemeExtension theme) {
    return GestureDetector(
      onTap: onRetry,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Text(
          retryLabel,
          style: TextStyle(
            fontFamily: AppConstant.instance.fontFamilyPoppins,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
            color: theme.snackbarText,
          ),
        ),
      ),
    );
  }
}
