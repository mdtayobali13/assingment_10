import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class NoticeEmptyStateWidget extends StatelessWidget {
  const NoticeEmptyStateWidget({super.key, this.isUnreadFilter = false});

  final bool isUnreadFilter;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: SizedBox(
          height: constraints.maxHeight,
          child: _buildContent(context),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 48, left: 32, right: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildIconCircle(context),
            const SizedBox(height: 20),
            _buildTitle(context),
            const SizedBox(height: 8),
            _buildSubtitle(context),
          ],
        ),
      ),
    );
  }

  Widget _buildIconCircle(BuildContext context) {
    final theme = context.noticeTheme;
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: theme.primarySoft,
        shape: BoxShape.circle,
      ),
      child: Icon(
        isUnreadFilter
            ? Icons.check_circle_outline_rounded
            : Icons.campaign_outlined,
        size: 34,
        color: theme.primary,
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    final key = isUnreadFilter
        ? 'notices.empty_unread.title'
        : 'notices.empty.title';
    return Text(
      key.tr(),
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 16.5,
        fontWeight: FontWeight.w700,
        color: context.noticeTheme.titleText,
      ),
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    final key = isUnreadFilter
        ? 'notices.empty_unread.subtitle'
        : 'notices.empty.subtitle';
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 235),
      child: Text(
        key.tr(),
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: AppConstant.instance.fontFamilyPoppins,
          fontSize: 13,
          height: 1.45,
          color: context.noticeTheme.subtitleText,
        ),
      ),
    );
  }
}
