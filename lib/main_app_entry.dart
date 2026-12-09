import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:assingment_ten_minutes/error_handling_screen/error_screen/error_screen.dart';
import 'package:assingment_ten_minutes/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notice_repository_provider.dart';
import 'package:assingment_ten_minutes/routes/app_routes.dart';
import 'package:assingment_ten_minutes/utils/app_size.dart';
import 'package:assingment_ten_minutes/utils/app_theme.dart';
import 'package:assingment_ten_minutes/utils/app_theme_configuration.dart';
import 'package:assingment_ten_minutes/utils/observer/logger_ob_server.dart';

final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();
final AppRoutes appRoutes = AppRoutes.instance;
final GlobalKey<OverlayState> appOverlayKey = GlobalKey<OverlayState>();

class MainAppEntry extends StatefulWidget {
  const MainAppEntry({super.key});

  @override
  State<MainAppEntry> createState() => _MainAppEntryState();
}

class _MainAppEntryState extends State<MainAppEntry> {
  Key providerKey = UniqueKey();
  void resetRiverpod() {
    setState(() {
      providerKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    /////////////////
    AppSize.size = MediaQuery.of(context).size;

    //////////////// main services
    return ProviderScope(
      key: providerKey,
      overrides: [
        noticeRepositoryProvider.overrideWithValue(
          NoticeRepositoryImpl.instance,
        ),
      ],
      observers: [LoggerObServer()],
      child: const MainApp(),
    );
  }
}

class MainApp extends ConsumerStatefulWidget {
  const MainApp({super.key});

  @override
  ConsumerState<MainApp> createState() => _MainAppState();
}

class _MainAppState extends ConsumerState<MainApp> {
  @override
  Widget build(BuildContext context) {
    final ThemeMode themeMode = ref.watch(themeProvider);
    return MaterialApp.router(
      scaffoldMessengerKey: rootScaffoldMessengerKey,
      debugShowCheckedModeBanner: false,
      routerConfig: appRoutes.router,
      title: "Assingment Ten Minutes",
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      color: Colors.white,
      themeAnimationCurve: Curves.easeInOut,
      themeAnimationDuration: Duration.zero,
      theme: AppThemeConfiguration.instance.lightThemeData,
      darkTheme: AppThemeConfiguration.instance.darkThemeData,
      themeMode: themeMode,

      builder: (context, child) {
        ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
          return Overlay(
            key: appOverlayKey,
            initialEntries: [OverlayEntry(builder: (context) => ErrorScreen())],
          );
        };

        return Overlay(
          key: appOverlayKey,
          initialEntries: [
            OverlayEntry(builder: (context) => child ?? SizedBox()),
          ],
        );
      },
    );
  }
}
