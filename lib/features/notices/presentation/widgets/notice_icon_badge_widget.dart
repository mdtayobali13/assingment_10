import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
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
    final theme = context.noticeTheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: isHighlighted ? theme.primarySoft : theme.neutralIconBg,
        borderRadius: BorderRadius.circular(theme.iconBadgeRadius),
      ),
      child: Icon(
        icon,
        size: 20,
        color: isHighlighted ? theme.primary : theme.subtitleText,
      ),
    );
  }
}
