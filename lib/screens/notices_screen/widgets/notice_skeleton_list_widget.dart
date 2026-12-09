import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_skeleton_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NoticeSkeletonListWidget extends StatelessWidget {
  const NoticeSkeletonListWidget({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.instance;
    return Skeletonizer(
      enabled: true,
      ignoreContainers: true,
      effect: ShimmerEffect(baseColor: colors.skeletonBase, highlightColor: colors.skeletonHighlight),
      child: _buildList(),
    );
  }

  Widget _buildList() {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(18, 2, 18, 24),
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (_, _) => const NoticeSkeletonCardWidget(),
    );
  }
}
