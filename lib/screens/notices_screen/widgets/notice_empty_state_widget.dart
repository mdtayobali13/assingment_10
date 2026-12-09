import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:flutter/material.dart';

class NoticeEmptyStateWidget extends StatelessWidget {
  const NoticeEmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: SizedBox(height: constraints.maxHeight, child: _buildContent()),
      ),
    );
  }

  Widget _buildContent() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 48, left: 32, right: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [_buildIconCircle(), const SizedBox(height: 20), _buildTitle(), const SizedBox(height: 8), _buildSubtitle()],
        ),
      ),
    );
  }

  Widget _buildIconCircle() {
    final colors = AppColors.instance;
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
      child: Icon(Icons.campaign_outlined, size: 34, color: colors.primary),
    );
  }

  Widget _buildTitle() {
    return Text(
      'No notices yet',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 16.5,
        fontWeight: FontWeight.w700,
        color: AppColors.instance.deepNavy,
      ),
    );
  }

  Widget _buildSubtitle() {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 235),
      child: Text(
        'New notices from your school show up here',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: AppConstant.instance.fontFamilyPoppins,
          fontSize: 13,
          height: 1.45,
          color: AppColors.instance.subtitleText,
        ),
      ),
    );
  }
}
