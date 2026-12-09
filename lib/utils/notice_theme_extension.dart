import 'dart:ui';

import 'package:assingment_ten_minutes/constant/app_colors.dart';
import 'package:flutter/material.dart';

class NoticeThemeExtension extends ThemeExtension<NoticeThemeExtension> {
  const NoticeThemeExtension({
    required this.pageBackground,
    required this.cardSurface,
    required this.cardBorder,
    required this.cardShadow,
    required this.primary,
    required this.primarySoft,
    required this.onPrimary,
    required this.titleText,
    required this.subtitleText,
    required this.mutedAction,
    required this.chipBorder,
    required this.neutralIconBg,
    required this.error,
    required this.errorSoft,
    required this.snackbarBackground,
    required this.snackbarText,
    required this.skeletonBase,
    required this.skeletonHighlight,
    this.pageHorizontal = 18,
    this.sectionGap = 14,
    this.listTopGap = 18,
    this.cardGap = 14,
    this.cardRadius = 16,
    this.iconBadgeRadius = 12,
  });

  final Color pageBackground;
  final Color cardSurface;
  final Color cardBorder;
  final Color cardShadow;
  final Color primary;
  final Color primarySoft;
  final Color onPrimary;
  final Color titleText;
  final Color subtitleText;
  final Color mutedAction;
  final Color chipBorder;
  final Color neutralIconBg;
  final Color error;
  final Color errorSoft;
  final Color snackbarBackground;
  final Color snackbarText;
  final Color skeletonBase;
  final Color skeletonHighlight;

  final double pageHorizontal;
  final double sectionGap;
  final double listTopGap;
  final double cardGap;
  final double cardRadius;
  final double iconBadgeRadius;

  static NoticeThemeExtension get light {
    final c = AppColors.instance;
    return NoticeThemeExtension(
      pageBackground: c.scaffoldBg,
      cardSurface: c.cardSurface,
      cardBorder: c.cardBorder,
      cardShadow: c.cardShadow,
      primary: c.primary,
      primarySoft: c.primarySoft,
      onPrimary: c.cardSurface,
      titleText: c.deepNavy,
      subtitleText: c.subtitleText,
      mutedAction: c.mutedAction,
      chipBorder: c.chipBorder,
      neutralIconBg: c.neutralIconBg,
      error: c.error,
      errorSoft: c.errorSoft,
      snackbarBackground: c.deepNavy,
      snackbarText: c.cardSurface,
      skeletonBase: c.skeletonBase,
      skeletonHighlight: c.skeletonHighlight,
    );
  }

  static NoticeThemeExtension get dark {
    final c = AppColors.instance;
    return NoticeThemeExtension(
      pageBackground: c.deepNavy,
      cardSurface: const Color(0xFF153140),
      cardBorder: const Color(0xFF1F4254),
      cardShadow: const Color(0x33000000),
      primary: const Color(0xFF22B8D6),
      primarySoft: const Color(0xFF123E4D),
      onPrimary: c.cardSurface,
      titleText: c.cardSurface,
      subtitleText: const Color(0xFF9FB4C0),
      mutedAction: const Color(0xFF607B89),
      chipBorder: const Color(0xFF244A5E),
      neutralIconBg: const Color(0xFF1D3B4B),
      error: c.error,
      errorSoft: const Color(0xFF3C2028),
      snackbarBackground: const Color(0xFF0A1A22),
      snackbarText: c.cardSurface,
      skeletonBase: const Color(0xFF1C3A4A),
      skeletonHighlight: const Color(0xFF264D61),
    );
  }

  @override
  NoticeThemeExtension copyWith({
    Color? pageBackground,
    Color? cardSurface,
    Color? cardBorder,
    Color? cardShadow,
    Color? primary,
    Color? primarySoft,
    Color? onPrimary,
    Color? titleText,
    Color? subtitleText,
    Color? mutedAction,
    Color? chipBorder,
    Color? neutralIconBg,
    Color? error,
    Color? errorSoft,
    Color? snackbarBackground,
    Color? snackbarText,
    Color? skeletonBase,
    Color? skeletonHighlight,
    double? pageHorizontal,
    double? sectionGap,
    double? listTopGap,
    double? cardGap,
    double? cardRadius,
    double? iconBadgeRadius,
  }) {
    return NoticeThemeExtension(
      pageBackground: pageBackground ?? this.pageBackground,
      cardSurface: cardSurface ?? this.cardSurface,
      cardBorder: cardBorder ?? this.cardBorder,
      cardShadow: cardShadow ?? this.cardShadow,
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      onPrimary: onPrimary ?? this.onPrimary,
      titleText: titleText ?? this.titleText,
      subtitleText: subtitleText ?? this.subtitleText,
      mutedAction: mutedAction ?? this.mutedAction,
      chipBorder: chipBorder ?? this.chipBorder,
      neutralIconBg: neutralIconBg ?? this.neutralIconBg,
      error: error ?? this.error,
      errorSoft: errorSoft ?? this.errorSoft,
      snackbarBackground: snackbarBackground ?? this.snackbarBackground,
      snackbarText: snackbarText ?? this.snackbarText,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      pageHorizontal: pageHorizontal ?? this.pageHorizontal,
      sectionGap: sectionGap ?? this.sectionGap,
      listTopGap: listTopGap ?? this.listTopGap,
      cardGap: cardGap ?? this.cardGap,
      cardRadius: cardRadius ?? this.cardRadius,
      iconBadgeRadius: iconBadgeRadius ?? this.iconBadgeRadius,
    );
  }

  @override
  NoticeThemeExtension lerp(
    covariant ThemeExtension<NoticeThemeExtension>? other,
    double t,
  ) {
    if (other is! NoticeThemeExtension) return this;
    return NoticeThemeExtension(
      pageBackground:
          Color.lerp(pageBackground, other.pageBackground, t) ?? pageBackground,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t) ?? cardSurface,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t) ?? cardBorder,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t) ?? cardShadow,
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t) ?? primarySoft,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t) ?? onPrimary,
      titleText: Color.lerp(titleText, other.titleText, t) ?? titleText,
      subtitleText:
          Color.lerp(subtitleText, other.subtitleText, t) ?? subtitleText,
      mutedAction: Color.lerp(mutedAction, other.mutedAction, t) ?? mutedAction,
      chipBorder: Color.lerp(chipBorder, other.chipBorder, t) ?? chipBorder,
      neutralIconBg:
          Color.lerp(neutralIconBg, other.neutralIconBg, t) ?? neutralIconBg,
      error: Color.lerp(error, other.error, t) ?? error,
      errorSoft: Color.lerp(errorSoft, other.errorSoft, t) ?? errorSoft,
      snackbarBackground:
          Color.lerp(snackbarBackground, other.snackbarBackground, t) ??
          snackbarBackground,
      snackbarText:
          Color.lerp(snackbarText, other.snackbarText, t) ?? snackbarText,
      skeletonBase:
          Color.lerp(skeletonBase, other.skeletonBase, t) ?? skeletonBase,
      skeletonHighlight:
          Color.lerp(skeletonHighlight, other.skeletonHighlight, t) ??
          skeletonHighlight,
      pageHorizontal:
          lerpDouble(pageHorizontal, other.pageHorizontal, t) ?? pageHorizontal,
      sectionGap: lerpDouble(sectionGap, other.sectionGap, t) ?? sectionGap,
      listTopGap: lerpDouble(listTopGap, other.listTopGap, t) ?? listTopGap,
      cardGap: lerpDouble(cardGap, other.cardGap, t) ?? cardGap,
      cardRadius: lerpDouble(cardRadius, other.cardRadius, t) ?? cardRadius,
      iconBadgeRadius:
          lerpDouble(iconBadgeRadius, other.iconBadgeRadius, t) ??
          iconBadgeRadius,
    );
  }
}

extension NoticeThemeContextExtension on BuildContext {
  NoticeThemeExtension get noticeTheme {
    final ext = Theme.of(this).extension<NoticeThemeExtension>();
    if (ext != null) return ext;
    return Theme.of(this).brightness == Brightness.dark
        ? NoticeThemeExtension.dark
        : NoticeThemeExtension.light;
  }
}
