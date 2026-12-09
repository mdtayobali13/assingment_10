import 'package:assingment_ten_minutes/features/notices/presentation/widgets/notices_body_widget.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:flutter/material.dart';

class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.noticeTheme.pageBackground,
      body: const SafeArea(child: NoticesBodyWidget()),
    );
  }
}
