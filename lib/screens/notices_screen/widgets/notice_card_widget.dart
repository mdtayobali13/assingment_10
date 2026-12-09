import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_model.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_card_header_widget.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_expanded_body_widget.dart';
import 'package:flutter/material.dart';

class NoticeCardWidget extends StatelessWidget {
  const NoticeCardWidget({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  final NoticeModel notice;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _buildDecoration(),
      child: Material(
        color: AppColors.instance.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
            child: _buildContent(),
          ),
        ),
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

  Widget _buildContent() {
    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NoticeCardHeaderWidget(notice: notice),
          if (isExpanded) NoticeExpandedBodyWidget(description: notice.description),
        ],
      ),
    );
  }
}
