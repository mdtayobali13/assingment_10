import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';
import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_filter.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notice_repository_provider.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notices_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_notifier.g.dart';

@Riverpod(keepAlive: true)
class NoticesNotifier extends _$NoticesNotifier {
  final Set<String> _inFlightReadIds = <String>{};
  bool _isMarkingAllRead = false;

  @override
  NoticesState build() {
    Future<void>.microtask(fetchNotices);
    return const NoticesState(isLoading: true);
  }

  Future<void> fetchNotices({NoticeFilter? filter}) async {
    final activeFilter = filter ?? state.selectedFilter;
    state = state.copyWith(
      selectedFilter: activeFilter,
      isLoading: true,
      expandedNoticeId: null,
      hasError: false,
    );
    final repo = ref.read(noticeRepositoryProvider);
    final result = activeFilter == NoticeFilter.unread
        ? await repo.getUnreadNotices()
        : await repo.getAllNotices();
    if (!ref.mounted) return;
    if (result == null) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        expandedNoticeId: null,
      );
      return;
    }
    state = state.copyWith(
      notices: result.notices,
      serverTime: result.serverTime,
      isLoading: false,
      hasError: false,
    );
  }

  Future<void> refresh() => fetchNotices();

  Future<void> retry() => fetchNotices();

  void selectFilter(NoticeFilter filter) {
    final previousFilter = state.selectedFilter;
    if (filter == NoticeFilter.unread ||
        previousFilter == NoticeFilter.unread) {
      fetchNotices(filter: filter);
      return;
    }
    state = state.copyWith(selectedFilter: filter, expandedNoticeId: null);
  }

  Future<bool> toggleExpand(String noticeId) async {
    if (state.expandedNoticeId == noticeId) {
      state = state.copyWith(expandedNoticeId: null);
      return true;
    }
    state = state.copyWith(expandedNoticeId: noticeId);
    final target = state.notices
        .where((item) => item.id == noticeId)
        .firstOrNull;
    if (target == null || target.isRead) return true;
    return markAsRead(noticeId);
  }

  Future<bool> markAsRead(String noticeId) async {
    if (_inFlightReadIds.contains(noticeId)) return true;
    _inFlightReadIds.add(noticeId);
    state = state.copyWith(notices: _updateReadFlag(noticeId, isRead: true));
    try {
      final result = await ref
          .read(noticeRepositoryProvider)
          .markNoticeRead(noticeId);
      if (!ref.mounted) return false;
      if (result != null && result.isRead) return true;
      state = state.copyWith(notices: _updateReadFlag(noticeId, isRead: false));
      return false;
    } finally {
      _inFlightReadIds.remove(noticeId);
    }
  }

  Future<bool> markAllRead() async {
    if (_isMarkingAllRead || !state.hasUnread) return true;
    _isMarkingAllRead = true;
    final previousNotices = state.notices;
    final optimistic = previousNotices
        .map((item) => item.copyWith(isRead: true))
        .toList(growable: false);
    state = state.copyWith(notices: optimistic, expandedNoticeId: null);
    try {
      final result = await ref
          .read(noticeRepositoryProvider)
          .markAllNoticesRead();
      if (!ref.mounted) return false;
      if (result != null) return true;
      state = state.copyWith(notices: previousNotices);
      return false;
    } finally {
      _isMarkingAllRead = false;
    }
  }

  List<NoticeEntity> _updateReadFlag(String noticeId, {required bool isRead}) {
    return state.notices
        .map(
          (item) => item.id == noticeId ? item.copyWith(isRead: isRead) : item,
        )
        .toList(growable: false);
  }
}
