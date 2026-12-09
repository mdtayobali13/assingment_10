import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_category.dart';
import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';
import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_filter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notices_state.freezed.dart';

@freezed
abstract class NoticesState with _$NoticesState {
  const NoticesState._();

  const factory NoticesState({
    @Default(<NoticeEntity>[]) List<NoticeEntity> notices,
    @Default('') String serverTime,
    @Default(NoticeFilter.all) NoticeFilter selectedFilter,
    String? expandedNoticeId,
    @Default(false) bool isLoading,
    @Default(false) bool hasError,
  }) = _NoticesState;

  int get unreadCount => notices.where((notice) => notice.isUnread).length;
  bool get hasUnread => unreadCount > 0;
  bool get isUnreadFilter => selectedFilter == NoticeFilter.unread;

  bool isExpanded(String noticeId) => expandedNoticeId == noticeId;

  List<NoticeEntity> get filteredNotices {
    return notices.where(_matchesFilter).toList(growable: false);
  }

  bool _matchesFilter(NoticeEntity notice) {
    return switch (selectedFilter) {
      NoticeFilter.all => true,
      NoticeFilter.unread => notice.isUnread || notice.id == expandedNoticeId,
      NoticeFilter.exams => notice.category == NoticeCategory.exams,
      NoticeFilter.classes => notice.category == NoticeCategory.classes,
    };
  }
}
