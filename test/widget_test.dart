import 'package:assingment_ten_minutes/routes/app_routes.dart';
import 'package:assingment_ten_minutes/routes/app_routes_key.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/models/notice_seed_data.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/notices_screen.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/providers/notices_provider.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_skeleton_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Initial route points to root path', () {
    expect(AppRoutes.instance.router.routeInformationProvider.value.uri.path, AppRoutesKey.instance.initial);
  });

  testWidgets('NoticesScreen shows shimmer skeleton while loading, then displays notices and interactions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: NoticesScreen())));
    await tester.pump();

    // Initial shimmer skeleton loading state
    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Mark all read'), findsNothing);
    expect(find.byType(NoticeSkeletonCardWidget), findsWidgets);

    // Wait for loading shimmer to complete
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();

    expect(find.text('Mark all read'), findsOneWidget);
    expect(find.text('Exam routine published'), findsOneWidget);
    expect(find.text('New'), findsNWidgets(2));

    // Tap card to expand inline details
    final firstDescription = NoticeSeedData.initialNotices.first.description;
    await tester.tap(find.text('Exam routine published'));
    await tester.pumpAndSettle();
    expect(find.text(firstDescription), findsOneWidget);

    // Tap Mark all read -> shows error snackbar -> RETRY marks all read
    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't mark as read"), findsOneWidget);
    expect(find.text('RETRY'), findsOneWidget);

    await tester.tap(find.text('RETRY'));
    await tester.pumpAndSettle();
    expect(find.text('New'), findsNothing);
    expect(find.text('No notices yet'), findsOneWidget);
    expect(find.text('New notices from your school show up here'), findsOneWidget);
  });

  testWidgets('NoticesScreen renders error state and recovers on Retry', (WidgetTester tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const MaterialApp(home: NoticesScreen())));
    await tester.pump();
    container.read(noticesProvider.notifier).setError();
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.text('Check your connection and try again.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(find.text('Mark all read'), findsNothing);

    await tester.tap(find.text('Retry'));
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();

    expect(find.text('Exam routine published'), findsOneWidget);
  });
}
