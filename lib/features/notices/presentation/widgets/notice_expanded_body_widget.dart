import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:flutter/material.dart';

class NoticeExpandedBodyWidget extends StatelessWidget {
  const NoticeExpandedBodyWidget({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 14),
        Divider(height: 1, thickness: 1, color: context.noticeTheme.cardBorder),
        const SizedBox(height: 14),
        _buildDescriptionText(context),
      ],
    );
  }

  Widget _buildDescriptionText(BuildContext context) {
    return Text(
      description,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 13,
        height: 1.55,
        color: context.noticeTheme.subtitleText,
      ),
    );
  }
}
