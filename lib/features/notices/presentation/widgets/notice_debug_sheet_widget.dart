import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:assingment_ten_minutes/constant/app_constant.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notice_repository_provider.dart';
import 'package:assingment_ten_minutes/features/notices/presentation/providers/notices_notifier.dart';
import 'package:assingment_ten_minutes/utils/app_theme.dart';
import 'package:assingment_ten_minutes/utils/notice_theme_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticeDebugSheetWidget extends ConsumerStatefulWidget {
  const NoticeDebugSheetWidget({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.instance.transparent,
      builder: (_) => const NoticeDebugSheetWidget(),
    );
  }

  @override
  ConsumerState<NoticeDebugSheetWidget> createState() =>
      _NoticeDebugSheetWidgetState();
}

class _NoticeDebugSheetWidgetState
    extends ConsumerState<NoticeDebugSheetWidget> {
  @override
  Widget build(BuildContext context) {
    final repo = ref.read(noticeRepositoryProvider);
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;
    return Material(
      color: context.noticeTheme.cardSurface,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
      clipBehavior: Clip.antiAlias,
      child: _buildSheetContent(repo.failNextLoadOnce, repo.failNextSaveOnce, isDark),
    );
  }

  Widget _buildSheetContent(bool failLoad, bool failSave, bool isDark) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHandle(),
            const SizedBox(height: 14),
            _buildTitle(),
            const SizedBox(height: 8),
            _buildLoadSwitch(failLoad),
            _buildSaveSwitch(failSave),
            _buildThemeSwitch(isDark),
            _buildLocaleSwitch(),
            _buildResetButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHandle() {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: context.noticeTheme.chipBorder,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      'notices.debug.title'.tr(),
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: context.noticeTheme.titleText,
      ),
    );
  }

  Widget _buildSwitchLabel(String key) {
    return Text(
      key.tr(),
      style: TextStyle(
        fontFamily: AppConstant.instance.fontFamilyPoppins,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: context.noticeTheme.titleText,
      ),
    );
  }

  Widget _buildLoadSwitch(bool value) {
    final theme = context.noticeTheme;
    return SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      activeTrackColor: theme.primary,
      activeThumbColor: theme.onPrimary,
      title: _buildSwitchLabel('notices.debug.fail_next_load'),
      value: value,
      onChanged: (v) => setState(
        () => ref.read(noticeRepositoryProvider).failNextLoadOnce = v,
      ),
    );
  }

  Widget _buildSaveSwitch(bool value) {
    final theme = context.noticeTheme;
    return SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      activeTrackColor: theme.primary,
      activeThumbColor: theme.onPrimary,
      title: _buildSwitchLabel('notices.debug.fail_next_save'),
      value: value,
      onChanged: (v) => setState(
        () => ref.read(noticeRepositoryProvider).failNextSaveOnce = v,
      ),
    );
  }

  Widget _buildThemeSwitch(bool isDark) {
    final theme = context.noticeTheme;
    return SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      activeTrackColor: theme.primary,
      activeThumbColor: theme.onPrimary,
      title: _buildSwitchLabel('notices.debug.dark_mode'),
      value: isDark,
      onChanged: (_) => ref.read(themeProvider.notifier).toggleTheme(),
    );
  }

  Widget _buildLocaleSwitch() {
    final theme = context.noticeTheme;
    final isBangla = context.locale.languageCode == 'bn';
    return SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      activeTrackColor: theme.primary,
      activeThumbColor: theme.onPrimary,
      title: _buildSwitchLabel('notices.debug.language_bn'),
      value: isBangla,
      onChanged: (v) =>
          context.setLocale(v ? const Locale('bn') : const Locale('en')),
    );
  }

  Widget _buildResetButton() {
    return TextButton(
      onPressed: _resetReadState,
      style: TextButton.styleFrom(padding: EdgeInsets.zero),
      child: Text(
        'notices.debug.reset_read'.tr(),
        style: TextStyle(
          fontFamily: AppConstant.instance.fontFamilyPoppins,
          color: context.noticeTheme.error,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Future<void> _resetReadState() async {
    Navigator.of(context).pop();
    await ref.read(noticeRepositoryProvider).resetReadState();
    await ref.read(noticesProvider.notifier).refresh();
  }
}
