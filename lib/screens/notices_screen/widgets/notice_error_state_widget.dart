import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:flutter/material.dart';

class NoticeErrorStateWidget extends StatelessWidget {
  const NoticeErrorStateWidget({
    super.key,
    required this.onRetry,
    this.title = "Couldn't load notices",
    this.subtitle = 'Check your connection and try again.',
  });

  final VoidCallback onRetry;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 48, left: 32, right: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [_buildIconCircle(), const SizedBox(height: 20), _buildTitle(), const SizedBox(height: 8), _buildSubtitle(), const SizedBox(height: 20), _buildRetryButton()],
        ),
      ),
    );
  }

  Widget _buildIconCircle() {
    final colors = AppColors.instance;
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(color: colors.errorSoft, shape: BoxShape.circle),
      child: Icon(Icons.warning_amber_rounded, size: 36, color: colors.error),
    );
  }

  Widget _buildTitle() {
    return Text(
      title,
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
        subtitle,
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

  Widget _buildRetryButton() {
    final colors = AppColors.instance;
    return FilledButton(
      onPressed: onRetry,
      style: FilledButton.styleFrom(
        backgroundColor: colors.primary,
        foregroundColor: colors.cardSurface,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 11),
        shape: const StadiumBorder(),
        elevation: 0,
      ),
      child: Text(
        'Retry',
        style: TextStyle(fontFamily: AppConstant.instance.fontFamilyPoppins, fontSize: 13.5, fontWeight: FontWeight.w600),
      ),
    );
  }
}
