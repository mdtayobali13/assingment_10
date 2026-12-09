import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:flutter/material.dart';

class NoticeErrorSnackbarWidget extends StatelessWidget {
  const NoticeErrorSnackbarWidget({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: _buildDecoration(),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, size: 20, color: AppColors.instance.error),
          const SizedBox(width: 12),
          Expanded(child: _buildMessage()),
          const SizedBox(width: 12),
          _buildRetryButton(),
        ],
      ),
    );
  }

  BoxDecoration _buildDecoration() {
    final colors = AppColors.instance;
    return BoxDecoration(
      color: colors.deepNavy,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(color: colors.cardShadow, blurRadius: 16, offset: const Offset(0, 6)),
      ],
    );
  }

  Widget _buildMessage() {
    return Text(
      message,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 13.5,
        fontWeight: FontWeight.w500,
        color: AppColors.instance.cardSurface,
      ),
    );
  }

  Widget _buildRetryButton() {
    return GestureDetector(
      onTap: onRetry,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Text(
          'RETRY',
          style: TextStyle(
            fontFamily: AppConstant.instance.fontFamilyPoppins,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
            color: AppColors.instance.cardSurface,
          ),
        ),
      ),
    );
  }
}
