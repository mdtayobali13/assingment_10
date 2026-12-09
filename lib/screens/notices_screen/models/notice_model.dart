import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_category.dart';

class NoticeModel {
  const NoticeModel({
    required this.id,
    required this.title,
    required this.timeAgo,
    required this.category,
    required this.description,
    required this.isUnread,
  });

  final String id;
  final String title;
  final String timeAgo;
  final NoticeCategory category;
  final String description;
  final bool isUnread;

  String get subtitle => '$timeAgo · ${category.label}';

  NoticeModel copyWith({bool? isUnread}) {
    return NoticeModel(
      id: id,
      title: title,
      timeAgo: timeAgo,
      category: category,
      description: description,
      isUnread: isUnread ?? this.isUnread,
    );
  }
}
