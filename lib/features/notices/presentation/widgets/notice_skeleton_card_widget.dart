import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_skeleton_lines_widget.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NoticeSkeletonCardWidget extends StatelessWidget {
  const NoticeSkeletonCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.noticeTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
      decoration: _buildDecoration(theme),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Bone(
            width: 42,
            height: 42,
            borderRadius: BorderRadius.circular(theme.iconBadgeRadius),
          ),
          const SizedBox(width: 14),
          const Expanded(child: NoticeSkeletonLinesWidget()),
        ],
      ),
    );
  }

  BoxDecoration _buildDecoration(NoticeThemeExtension theme) {
    return BoxDecoration(
      color: theme.cardSurface,
      borderRadius: BorderRadius.circular(theme.cardRadius),
      border: Border.all(color: theme.cardBorder),
      boxShadow: [
        BoxShadow(
          color: theme.cardShadow,
          blurRadius: 14,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}
