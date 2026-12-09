import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:flutter/material.dart';

class NoticeIconBadgeWidget extends StatelessWidget {
  const NoticeIconBadgeWidget({
    super.key,
    required this.icon,
    required this.isHighlighted,
  });

  final IconData icon;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.instance;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: isHighlighted ? colors.primarySoft : colors.neutralIconBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        icon,
        size: 20,
        color: isHighlighted ? colors.primary : colors.subtitleText,
      ),
    );
  }
}
