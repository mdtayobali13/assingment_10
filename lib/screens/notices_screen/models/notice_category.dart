import 'package:flutter/material.dart';

enum NoticeCategory {
  exams(label: 'Exams', icon: Icons.assignment_turned_in_outlined),
  classes(label: 'Classes', icon: Icons.videocam_outlined),
  general(label: 'General', icon: Icons.description_outlined);

  const NoticeCategory({required this.label, required this.icon});

  final String label;
  final IconData icon;
}
