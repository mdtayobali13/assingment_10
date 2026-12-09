import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:flutter/material.dart';

class NoticesTitleWidget extends StatelessWidget {
  const NoticesTitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Notices',
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 26,
        fontWeight: FontWeight.w800,
        color: AppColors.instance.deepNavy,
        letterSpacing: -0.5,
      ),
    );
  }
}
