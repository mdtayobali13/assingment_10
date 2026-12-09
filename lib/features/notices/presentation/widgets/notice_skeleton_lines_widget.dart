import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NoticeSkeletonLinesWidget extends StatelessWidget {
  const NoticeSkeletonLinesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) => _buildBars(constraints.maxWidth),
    );
  }

  Widget _buildBars(double maxWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Bone(
          width: maxWidth * 0.82,
          height: 11,
          borderRadius: BorderRadius.circular(999),
        ),
        const SizedBox(height: 10),
        Bone(
          width: maxWidth * 0.48,
          height: 9.5,
          borderRadius: BorderRadius.circular(999),
        ),
      ],
    );
  }
}
