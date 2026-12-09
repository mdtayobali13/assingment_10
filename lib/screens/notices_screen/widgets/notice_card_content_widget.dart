import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_model.dart';
import 'package:flutter/material.dart';

class NoticeCardContentWidget extends StatelessWidget {
  const NoticeCardContentWidget({super.key, required this.notice});

  final NoticeModel notice;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildTitle(),
        const SizedBox(height: 3),
        _buildSubtitle(),
      ],
    );
  }

  Widget _buildTitle() {
    return Text(
      notice.title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
        color: AppColors.instance.deepNavy,
        height: 1.25,
      ),
    );
  }

  Widget _buildSubtitle() {
    return Text(
      notice.subtitle,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.instance.subtitleText,
      ),
    );
  }
}
