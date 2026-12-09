import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_card_header_widget.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_expanded_body_widget.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class NoticeCardWidget extends StatelessWidget {
  const NoticeCardWidget({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  final NoticeEntity notice;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(context.noticeTheme.cardRadius);
    return Container(
      decoration: _buildDecoration(context, radius),
      child: Material(
        color: AppColors.instance.transparent,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
            child: _buildContent(context),
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildDecoration(BuildContext context, BorderRadius radius) {
    final theme = context.noticeTheme;
    return BoxDecoration(
      color: theme.cardSurface,
      borderRadius: radius,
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

  Widget _buildContent(BuildContext context) {
    final lang = context.locale.languageCode;
    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NoticeCardHeaderWidget(notice: notice),
          if (isExpanded)
            NoticeExpandedBodyWidget(description: notice.bodyForLocale(lang)),
        ],
      ),
    );
  }
}
