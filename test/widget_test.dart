import 'package:assingment_ten_minutes/features/notices/data/models/notice_dto.dart';
import 'package:assingment_ten_minutes/features/notices/data/models/notice_read_response_dto.dart';
import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';
import 'package:assingment_ten_minutes/features/notices/domain/repositories/notice_repository.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notice_repository_provider.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/screens/notices_screen.dart';
import 'package:assingment_ten_minutes/routes/app_routes.dart';
import 'package:assingment_ten_minutes/routes/app_routes_key.dart';
import 'package:assingment_ten_minutes/utils/app_theme_configuration.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Map<String, dynamic> _sampleNoticesResponse = {
  'server_time': '2026-12-09T11:48:47+06:00',
  'notices': [
    {
      'id': 'n_001',
      'category': 'classes',
      'title_en': 'Class rescheduled',
      'title_bn': 'ক্লাসের সময় পরিবর্তন',
      'body_en': "Tomorrow's Math class moves from 4 PM to 5 PM.",
      'body_bn': 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      'published_at': '09:45:00',
      'is_read': false,
    },
    {
      'id': 'n_002',
      'category': 'general',
      'title_en': 'Holiday notice',
      'title_bn': 'ছুটির বিজ্ঞপ্তি',
      'body_en': 'Classes will be off on Monday for the national holiday.',
      'body_bn': 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
      'published_at': '11:59:59',
      'is_read': true,
    },
    {
      'id': 'n_003',
      'category': 'exams',
      'title_en': 'Exam reminder',
      'title_bn': 'পরীক্ষার অনুস্মারক',
      'body_en':
          'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.',
      'body_bn':
          'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে। ১০ মিনিট আগে প্রস্তুত থাকুন।',
      'published_at': '16:00:01',
      'is_read': false,
    },
  ],
};

class _FakeNoticeRepository implements NoticeRepository {
  _FakeNoticeRepository({
    this.shouldFail = false,
    this.shouldFailMarkRead = false,
  });

  bool shouldFail;
  bool shouldFailMarkRead;
  String? lastFilter;

  @override
  bool get failNextLoadOnce => shouldFail;

  @override
  set failNextLoadOnce(bool value) => shouldFail = value;

  @override
  bool get failNextSaveOnce => shouldFailMarkRead;

  @override
  set failNextSaveOnce(bool value) => shouldFailMarkRead = value;

  @override
  Future<void> resetReadState() async {}

  @override
  Future<NoticeFeedEntity?> getNotices({String? filter}) async {
    lastFilter = filter;
    if (shouldFail) return null;
    final feed = NoticeResponseDto.fromJson(_sampleNoticesResponse).toEntity();
    if (filter == 'unread') {
      return feed.copyWith(
        notices: feed.notices.where((n) => n.isUnread).toList(),
      );
    }
    return feed;
  }

  @override
  Future<NoticeFeedEntity?> getAllNotices() => getNotices();

  @override
  Future<NoticeFeedEntity?> getUnreadNotices() => getNotices(filter: 'unread');

  @override
  Future<NoticeReadResultEntity?> markNoticeRead(String id) async {
    if (shouldFailMarkRead) return null;
    return NoticeReadResultEntity(id: id, isRead: true);
  }

  @override
  Future<NoticeReadAllResultEntity?> markAllNoticesRead() async {
    if (shouldFailMarkRead) return null;
    return const NoticeReadAllResultEntity(updated: 2);
  }
}

Widget _buildTestApp(NoticeRepository repo) {
  return EasyLocalization(
    supportedLocales: const [Locale('en'), Locale('bn')],
    path: 'assets/translations',
    fallbackLocale: const Locale('en'),
    child: ProviderScope(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      child: Builder(
        builder: (context) => MaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          theme: AppThemeConfiguration.instance.lightThemeData,
          darkTheme: AppThemeConfiguration.instance.darkThemeData,
          home: const NoticesScreen(),
        ),
      ),
    ),
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await EasyLocalization.ensureInitialized();
  });

  test('Initial route points to root path', () {
    expect(
      AppRoutes.instance.router.routeInformationProvider.value.uri.path,
      AppRoutesKey.instance.initial,
    );
  });

  test('Freezed DTOs parse GET and POST JSON payloads', () {
    final feed = NoticeResponseDto.fromJson(_sampleNoticesResponse).toEntity();
    expect(feed.serverTime, '2026-12-09T11:48:47+06:00');
    expect(feed.notices.length, 3);

    final single = NoticeReadResponseDto.fromJson({
      'id': 'n_001',
      'is_read': true,
    }).toEntity();
    expect(single.id, 'n_001');
    expect(single.isRead, isTrue);

    final all = NoticeReadAllResponseDto.fromJson({'updated': 2}).toEntity();
    expect(all.updated, 2);
  });

  testWidgets(
    'NoticesScreen supports optimistic mark-as-read, rollback snackbar, and unread filter',
    (WidgetTester tester) async {
      final fakeRepo = _FakeNoticeRepository(shouldFailMarkRead: true);
      await tester.pumpWidget(_buildTestApp(fakeRepo));
      await tester.pumpAndSettle();

      expect(fakeRepo.lastFilter, isNull);
      expect(find.text('Class rescheduled'), findsOneWidget);

      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();
      expect(fakeRepo.lastFilter, 'unread');

      await tester.tap(find.text('Mark all read'));
      await tester.pumpAndSettle();
      expect(find.text("Couldn't mark as read"), findsOneWidget);

      fakeRepo.shouldFailMarkRead = false;
      await tester.tap(find.text('RETRY'));
      await tester.pumpAndSettle();
      expect(find.text("You're all caught up"), findsOneWidget);
    },
  );

  testWidgets('NoticesScreen renders error state and recovers on Retry', (
    WidgetTester tester,
  ) async {
    final fakeRepo = _FakeNoticeRepository(shouldFail: true);
    await tester.pumpWidget(_buildTestApp(fakeRepo));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load notices"), findsOneWidget);
    fakeRepo.shouldFail = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Class rescheduled'), findsOneWidget);
  });
}
