import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:flutter/material.dart';

class NoticeFilterChipWidget extends StatelessWidget {
  const NoticeFilterChipWidget({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
        decoration: _buildDecoration(),
        alignment: Alignment.center,
        child: _buildLabel(),
      ),
    );
  }

  BoxDecoration _buildDecoration() {
    final colors = AppColors.instance;
    return BoxDecoration(
      color: isSelected ? colors.primary : colors.cardSurface,
      borderRadius: BorderRadius.circular(999),
      border: Border.all(
        color: isSelected ? colors.primary : colors.chipBorder,
      ),
    );
  }

  Widget _buildLabel() {
    final colors = AppColors.instance;
    return Text(
      label,
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 12.5,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        color: isSelected ? colors.cardSurface : colors.deepNavy,
      ),
    );
  }
}
