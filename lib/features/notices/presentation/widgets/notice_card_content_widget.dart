import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class NoticeCardContentWidget extends StatelessWidget {
  const NoticeCardContentWidget({super.key, required this.notice});

  final NoticeEntity notice;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildTitle(context),
        const SizedBox(height: 3),
        _buildSubtitle(context),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    final theme = context.noticeTheme;
    return Text(
      notice.titleForLocale(context.locale.languageCode),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 14.5,
        fontWeight: notice.isUnread ? FontWeight.w700 : FontWeight.w600,
        color: notice.isUnread
            ? theme.titleText
            : theme.titleText.withValues(alpha: 0.8),
        height: 1.25,
      ),
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    final categoryLabel = notice.category.translationKey.tr();
    return Text(
      '${notice.formattedPublishedAt} · $categoryLabel',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: context.noticeTheme.subtitleText,
      ),
    );
  }
}
