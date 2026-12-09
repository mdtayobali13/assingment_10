import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_skeleton_card_widget.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NoticeSkeletonListWidget extends StatelessWidget {
  const NoticeSkeletonListWidget({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final theme = context.noticeTheme;
    return Skeletonizer(
      enabled: true,
      ignoreContainers: true,
      effect: ShimmerEffect(
        baseColor: theme.skeletonBase,
        highlightColor: theme.skeletonHighlight,
      ),
      child: _buildList(theme),
    );
  }

  Widget _buildList(NoticeThemeExtension theme) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        theme.pageHorizontal,
        2,
        theme.pageHorizontal,
        24,
      ),
      itemCount: itemCount,
      separatorBuilder: (_, _) => SizedBox(height: theme.cardGap),
      itemBuilder: (_, _) => const NoticeSkeletonCardWidget(),
    );
  }
}
