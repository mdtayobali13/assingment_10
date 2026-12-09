import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_category.dart';
import 'package:flutter/material.dart';

extension NoticeCategoryUiExtension on NoticeCategory {
  IconData get icon {
    return switch (this) {
      NoticeCategory.exams => Icons.assignment_turned_in_outlined,
      NoticeCategory.classes => Icons.videocam_outlined,
      NoticeCategory.general => Icons.description_outlined,
    };
  }
}
