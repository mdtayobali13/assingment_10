import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/constant/app_constant.dart';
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
        Divider(height: 1, thickness: 1, color: AppColors.instance.cardBorder),
        const SizedBox(height: 14),
        _buildDescriptionText(),
      ],
    );
  }

  Widget _buildDescriptionText() {
    return Text(
      description,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 13,
        height: 1.55,
        color: AppColors.instance.subtitleText,
      ),
    );
  }
}
