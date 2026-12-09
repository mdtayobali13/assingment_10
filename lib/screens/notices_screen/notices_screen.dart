import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notices_body_widget.dart';
import 'package:flutter/material.dart';

class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.instance.scaffoldBg,
      body: const SafeArea(child: NoticesBodyWidget()),
    );
  }
}
