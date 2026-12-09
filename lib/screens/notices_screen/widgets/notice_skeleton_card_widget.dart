import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_skeleton_lines_widget.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NoticeSkeletonCardWidget extends StatelessWidget {
  const NoticeSkeletonCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
      decoration: _buildDecoration(),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Bone(width: 42, height: 42, borderRadius: BorderRadius.all(Radius.circular(12))),
          SizedBox(width: 14),
          Expanded(child: NoticeSkeletonLinesWidget()),
        ],
      ),
    );
  }

  BoxDecoration _buildDecoration() {
    final colors = AppColors.instance;
    return BoxDecoration(
      color: colors.cardSurface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: colors.cardBorder),
      boxShadow: [
        BoxShadow(color: colors.cardShadow, blurRadius: 14, offset: const Offset(0, 4)),
      ],
    );
  }
}
