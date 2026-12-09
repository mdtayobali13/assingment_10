import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notice_debug_sheet_widget.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class NoticesTitleWidget extends StatelessWidget {
  const NoticesTitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => NoticeDebugSheetWidget.show(context),
      onLongPress: () => NoticeDebugSheetWidget.show(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: _buildText(context),
      ),
    );
  }

  Widget _buildText(BuildContext context) {
    return Text(
      'notices.title'.tr(),
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 26,
        fontWeight: FontWeight.w800,
        color: context.noticeTheme.titleText,
        letterSpacing: -0.5,
      ),
    );
  }
}
