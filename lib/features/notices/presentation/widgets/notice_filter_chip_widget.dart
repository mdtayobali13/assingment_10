import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:flutter/material.dart';

class NoticeFilterChipWidget extends StatelessWidget {
  const NoticeFilterChipWidget({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.badgeCount = 0,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: _buildDecoration(context),
        alignment: Alignment.center,
        child: _buildRow(context),
      ),
    );
  }

  BoxDecoration _buildDecoration(BuildContext context) {
    final theme = context.noticeTheme;
    return BoxDecoration(
      color: isSelected ? theme.primary : theme.cardSurface,
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: isSelected ? theme.primary : theme.chipBorder),
    );
  }

  Widget _buildRow(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildLabel(context),
        if (badgeCount > 0) ...[
          const SizedBox(width: 6),
          _buildCountBadge(context),
        ],
      ],
    );
  }

  Widget _buildLabel(BuildContext context) {
    final theme = context.noticeTheme;
    return Text(
      label,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 12.5,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        color: isSelected ? theme.onPrimary : theme.titleText,
      ),
    );
  }

  Widget _buildCountBadge(BuildContext context) {
    final theme = context.noticeTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: isSelected
            ? theme.onPrimary.withValues(alpha: 0.22)
            : theme.primarySoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '$badgeCount',
        style: TextStyle(
          fontFamily: AppConstant.instance.fontFamilyPoppins,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: isSelected ? theme.onPrimary : theme.primary,
        ),
      ),
    );
  }
}
