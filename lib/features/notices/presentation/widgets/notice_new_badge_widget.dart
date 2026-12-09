import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class NoticeNewBadgeWidget extends StatelessWidget {
  const NoticeNewBadgeWidget({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.noticeTheme;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
        decoration: BoxDecoration(
          color: theme.primarySoft,
          borderRadius: BorderRadius.circular(999),
        ),
        child: _buildLabel(theme),
      ),
    );
  }

  Widget _buildLabel(NoticeThemeExtension theme) {
    return Text(
      'notices.badges.new'.tr(),
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        color: theme.primary,
      ),
    );
  }
}
