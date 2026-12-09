import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:flutter/material.dart';

class NoticeNewBadgeWidget extends StatelessWidget {
  const NoticeNewBadgeWidget({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.instance;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
        decoration: BoxDecoration(color: colors.primarySoft, borderRadius: BorderRadius.circular(999)),
        child: _buildLabel(colors),
      ),
    );
  }

  Widget _buildLabel(AppColors colors) {
    return Text(
      'New',
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        color: colors.primary,
      ),
    );
  }
}
