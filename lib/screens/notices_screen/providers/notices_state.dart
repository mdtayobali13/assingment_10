import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_category.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_filter.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_model.dart';

class NoticesState {
  const NoticesState({
    required this.notices,
    this.selectedFilter = NoticeFilter.all,
    this.expandedNoticeId,
    this.isLoading = false,
    this.errorMessage,
  });

  final List<NoticeModel> notices;
  final NoticeFilter selectedFilter;
  final String? expandedNoticeId;
  final bool isLoading;
  final String? errorMessage;

  bool get hasUnread => notices.any((notice) => notice.isUnread);
  bool get hasError => errorMessage != null;

  bool isExpanded(String noticeId) => expandedNoticeId == noticeId;

  List<NoticeModel> get filteredNotices {
    return notices.where(_matchesFilter).toList(growable: false);
  }

  bool _matchesFilter(NoticeModel notice) {
    return switch (selectedFilter) {
      NoticeFilter.all => true,
      NoticeFilter.unread => notice.isUnread,
      NoticeFilter.exams => notice.category == NoticeCategory.exams,
      NoticeFilter.classes => notice.category == NoticeCategory.classes,
    };
  }

  NoticesState copyWith({
    List<NoticeModel>? notices,
    NoticeFilter? selectedFilter,
    String? expandedNoticeId,
    bool? isLoading,
    String? errorMessage,
    bool clearExpanded = false,
    bool clearError = false,
  }) {
    return NoticesState(
      notices: notices ?? this.notices,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      expandedNoticeId: clearExpanded ? null : (expandedNoticeId ?? this.expandedNoticeId),
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
