import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_category.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_model.dart';

class NoticeSeedData {
  NoticeSeedData._();

  static const List<NoticeModel> initialNotices = [
    NoticeModel(
      id: 'notice_1',
      title: 'Exam routine published',
      timeAgo: '2 h ago',
      category: NoticeCategory.exams,
      description:
          'The upcoming mid-term exam routine has been published. Please review your subject schedule and seating plan before the exam week begins.',
      isUnread: true,
    ),
    NoticeModel(
      id: 'notice_2',
      title: 'New live class added',
      timeAgo: 'Yesterday',
      category: NoticeCategory.classes,
      description:
          'A special interactive live revision class has been scheduled for this week. Join on time from your course dashboard.',
      isUnread: true,
    ),
    NoticeModel(
      id: 'notice_3',
      title: 'Holiday notice',
      timeAgo: 'Mon',
      category: NoticeCategory.general,
      description:
          'All regular classes and administrative offices will remain closed on the upcoming public holiday. Regular activities resume the next morning.',
      isUnread: false,
    ),
    NoticeModel(
      id: 'notice_4',
      title: 'Fee reminder',
      timeAgo: 'Sun',
      category: NoticeCategory.general,
      description:
          'This is a gentle reminder to complete your monthly tuition payment before the due date to avoid late fees.',
      isUnread: false,
    ),
  ];
}
