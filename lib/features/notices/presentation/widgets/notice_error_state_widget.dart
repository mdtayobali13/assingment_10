import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class NoticeErrorStateWidget extends StatelessWidget {
  const NoticeErrorStateWidget({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 48, left: 32, right: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildIconCircle(context),
            const SizedBox(height: 20),
            _buildTitle(context),
            const SizedBox(height: 8),
            _buildSubtitle(context),
            const SizedBox(height: 20),
            _buildRetryButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildIconCircle(BuildContext context) {
    final theme = context.noticeTheme;
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(color: theme.errorSoft, shape: BoxShape.circle),
      child: Icon(Icons.warning_amber_rounded, size: 36, color: theme.error),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      'notices.error.title'.tr(),
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 16.5,
        fontWeight: FontWeight.w700,
        color: context.noticeTheme.titleText,
      ),
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 235),
      child: Text(
        'notices.error.subtitle'.tr(),
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: AppConstant.instance.fontFamilyPoppins,
          fontSize: 13,
          height: 1.45,
          color: context.noticeTheme.subtitleText,
        ),
      ),
    );
  }

  Widget _buildRetryButton(BuildContext context) {
    final theme = context.noticeTheme;
    return FilledButton(
      onPressed: onRetry,
      style: FilledButton.styleFrom(
        backgroundColor: theme.primary,
        foregroundColor: theme.onPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 11),
        shape: const StadiumBorder(),
        elevation: 0,
      ),
      child: Text(
        'notices.error.retry'.tr(),
        style: TextStyle(
          fontFamily: AppConstant.instance.fontFamilyPoppins,
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
