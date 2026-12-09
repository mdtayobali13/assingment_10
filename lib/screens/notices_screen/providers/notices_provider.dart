import 'dart:async';

import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_filter.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_model.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_seed_data.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/providers/notices_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final noticesProvider = NotifierProvider<NoticesNotifier, NoticesState>(
  NoticesNotifier.new,
);

class NoticesNotifier extends Notifier<NoticesState> {
  static const Duration _loadDuration = Duration(milliseconds: 1200);
  Timer? _loadTimer;

  @override
  NoticesState build() {
    ref.onDispose(() => _loadTimer?.cancel());
    _scheduleLoadComplete();
    return const NoticesState(notices: NoticeSeedData.initialNotices, isLoading: true);
  }

  void _scheduleLoadComplete() {
    _loadTimer?.cancel();
    _loadTimer = Timer(_loadDuration, () => state = state.copyWith(isLoading: false, clearError: true));
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, clearExpanded: true, clearError: true);
    _scheduleLoadComplete();
    await Future<void>.delayed(_loadDuration);
  }

  Future<void> retry() => refresh();

  void setError([String message = "Couldn't load notices"]) {
    _loadTimer?.cancel();
    state = state.copyWith(isLoading: false, errorMessage: message, clearExpanded: true);
  }

  void selectFilter(NoticeFilter filter) {
    state = state.copyWith(selectedFilter: filter, clearExpanded: true);
  }

  void toggleExpand(String noticeId) {
    final isCurrentlyExpanded = state.expandedNoticeId == noticeId;
    if (isCurrentlyExpanded) {
      state = state.copyWith(notices: _markReadList(noticeId), clearExpanded: true);
      return;
    }
    state = state.copyWith(expandedNoticeId: noticeId);
  }

  void markAsRead(String noticeId) {
    state = state.copyWith(notices: _markReadList(noticeId));
  }

  void markAllRead() {
    final updated = state.notices
        .map((item) => item.copyWith(isUnread: false))
        .toList(growable: false);
    state = state.copyWith(notices: updated, clearExpanded: true);
  }

  List<NoticeModel> _markReadList(String noticeId) {
    return state.notices
        .map((item) => item.id == noticeId ? item.copyWith(isUnread: false) : item)
        .toList(growable: false);
  }
}
