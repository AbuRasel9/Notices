import 'package:flutter/material.dart';

/// Core color palette defined in the Assessment Brief.
abstract final class AppColors {
  // Brand & brief-specified palette
  static const Color primary = Color(0xFF0891B2);
  static const Color primaryDark = Color(0xFF22B8D6);
  static const Color lightBackground = Color(0xFFE6F6FA);
  static const Color darkText = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);

  // Light neutrals
  static const Color lightScaffold = Color(0xFFF6FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFD9E8EE);
  static const Color lightUnreadBorder = Color(0xFF7DD3E8);
  static const Color lightMutedText = Color(0xFF536A75);
  static const Color lightSubtleText = Color(0xFF6B808A);
  static const Color lightSkeletonBase = Color(0xFFE3EEF2);
  static const Color lightSkeletonHighlight = Color(0xFFF3F9FB);

  // Dark neutrals
  static const Color darkScaffold = Color(0xFF0B161C);
  static const Color darkSurface = Color(0xFF12232C);
  static const Color darkUnreadSurface = Color(0xFF13313D);
  static const Color darkBorder = Color(0xFF203844);
  static const Color darkUnreadBorder = Color(0xFF1C6B82);
  static const Color darkPrimaryText = Color(0xFFECF6F9);
  static const Color darkMutedText = Color(0xFF9BB4BF);
  static const Color darkSubtleText = Color(0xFF7B95A1);
  static const Color darkSkeletonBase = Color(0xFF182C36);
  static const Color darkSkeletonHighlight = Color(0xFF223C49);

  // Category accents (calm, accessible)
  static const Color classesAccent = Color(0xFF0891B2);
  static const Color examsAccent = Color(0xFFD97706);
  static const Color generalAccent = Color(0xFF4F6D7A);

  static const Color classesAccentDark = Color(0xFF38BDF8);
  static const Color examsAccentDark = Color(0xFFFBBF24);
  static const Color generalAccentDark = Color(0xFF94B0BD);

  // Success / positive swipe cue
  static const Color success = Color(0xFF16A34A);
  static const Color successDark = Color(0xFF22C55E);
}

/// Theme extension supplying semantic colors for notice cards, states, and chips.
@immutable
class NoticeThemeColors extends ThemeExtension<NoticeThemeColors> {
  const NoticeThemeColors({
    required this.unreadCardBackground,
    required this.readCardBackground,
    required this.unreadCardBorder,
    required this.readCardBorder,
    required this.unreadAccentBar,
    required this.primaryText,
    required this.mutedText,
    required this.subtleText,
    required this.newBadgeBackground,
    required this.newBadgeForeground,
    required this.unreadCountBackground,
    required this.unreadCountForeground,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.classesAccent,
    required this.examsAccent,
    required this.generalAccent,
    required this.swipeReadBackground,
    required this.swipeUnreadBackground,
    required this.snackbarBackground,
    required this.snackbarForeground,
    required this.snackbarAction,
  });

  final Color unreadCardBackground;
  final Color readCardBackground;
  final Color unreadCardBorder;
  final Color readCardBorder;
  final Color unreadAccentBar;
  final Color primaryText;
  final Color mutedText;
  final Color subtleText;
  final Color newBadgeBackground;
  final Color newBadgeForeground;
  final Color unreadCountBackground;
  final Color unreadCountForeground;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color classesAccent;
  final Color examsAccent;
  final Color generalAccent;
  final Color swipeReadBackground;
  final Color swipeUnreadBackground;
  final Color snackbarBackground;
  final Color snackbarForeground;
  final Color snackbarAction;

  static const NoticeThemeColors light = NoticeThemeColors(
    unreadCardBackground: AppColors.lightBackground,
    readCardBackground: AppColors.lightSurface,
    unreadCardBorder: AppColors.lightUnreadBorder,
    readCardBorder: AppColors.lightBorder,
    unreadAccentBar: AppColors.primary,
    primaryText: AppColors.darkText,
    mutedText: AppColors.lightMutedText,
    subtleText: AppColors.lightSubtleText,
    newBadgeBackground: AppColors.primary,
    newBadgeForeground: Colors.white,
    unreadCountBackground: AppColors.lightBackground,
    unreadCountForeground: AppColors.primary,
    skeletonBase: AppColors.lightSkeletonBase,
    skeletonHighlight: AppColors.lightSkeletonHighlight,
    classesAccent: AppColors.classesAccent,
    examsAccent: AppColors.examsAccent,
    generalAccent: AppColors.generalAccent,
    swipeReadBackground: AppColors.primary,
    swipeUnreadBackground: AppColors.examsAccent,
    snackbarBackground: AppColors.darkText,
    snackbarForeground: Colors.white,
    snackbarAction: Color(0xFF67E8F9),
  );

  static const NoticeThemeColors dark = NoticeThemeColors(
    unreadCardBackground: AppColors.darkUnreadSurface,
    readCardBackground: AppColors.darkSurface,
    unreadCardBorder: AppColors.darkUnreadBorder,
    readCardBorder: AppColors.darkBorder,
    unreadAccentBar: AppColors.primaryDark,
    primaryText: AppColors.darkPrimaryText,
    mutedText: AppColors.darkMutedText,
    subtleText: AppColors.darkSubtleText,
    newBadgeBackground: AppColors.primaryDark,
    newBadgeForeground: Color(0xFF06202A),
    unreadCountBackground: AppColors.darkUnreadSurface,
    unreadCountForeground: AppColors.primaryDark,
    skeletonBase: AppColors.darkSkeletonBase,
    skeletonHighlight: AppColors.darkSkeletonHighlight,
    classesAccent: AppColors.classesAccentDark,
    examsAccent: AppColors.examsAccentDark,
    generalAccent: AppColors.generalAccentDark,
    swipeReadBackground: AppColors.primary,
    swipeUnreadBackground: AppColors.examsAccent,
    snackbarBackground: Color(0xFF1E3540),
    snackbarForeground: AppColors.darkPrimaryText,
    snackbarAction: Color(0xFF67E8F9),
  );

  @override
  NoticeThemeColors copyWith({
    Color? unreadCardBackground,
    Color? readCardBackground,
    Color? unreadCardBorder,
    Color? readCardBorder,
    Color? unreadAccentBar,
    Color? primaryText,
    Color? mutedText,
    Color? subtleText,
    Color? newBadgeBackground,
    Color? newBadgeForeground,
    Color? unreadCountBackground,
    Color? unreadCountForeground,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? classesAccent,
    Color? examsAccent,
    Color? generalAccent,
    Color? swipeReadBackground,
    Color? swipeUnreadBackground,
    Color? snackbarBackground,
    Color? snackbarForeground,
    Color? snackbarAction,
  }) {
    return NoticeThemeColors(
      unreadCardBackground: unreadCardBackground ?? this.unreadCardBackground,
      readCardBackground: readCardBackground ?? this.readCardBackground,
      unreadCardBorder: unreadCardBorder ?? this.unreadCardBorder,
      readCardBorder: readCardBorder ?? this.readCardBorder,
      unreadAccentBar: unreadAccentBar ?? this.unreadAccentBar,
      primaryText: primaryText ?? this.primaryText,
      mutedText: mutedText ?? this.mutedText,
      subtleText: subtleText ?? this.subtleText,
      newBadgeBackground: newBadgeBackground ?? this.newBadgeBackground,
      newBadgeForeground: newBadgeForeground ?? this.newBadgeForeground,
      unreadCountBackground:
          unreadCountBackground ?? this.unreadCountBackground,
      unreadCountForeground:
          unreadCountForeground ?? this.unreadCountForeground,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      classesAccent: classesAccent ?? this.classesAccent,
      examsAccent: examsAccent ?? this.examsAccent,
      generalAccent: generalAccent ?? this.generalAccent,
      swipeReadBackground: swipeReadBackground ?? this.swipeReadBackground,
      swipeUnreadBackground:
          swipeUnreadBackground ?? this.swipeUnreadBackground,
      snackbarBackground: snackbarBackground ?? this.snackbarBackground,
      snackbarForeground: snackbarForeground ?? this.snackbarForeground,
      snackbarAction: snackbarAction ?? this.snackbarAction,
    );
  }

  @override
  NoticeThemeColors lerp(ThemeExtension<NoticeThemeColors>? other, double t) {
    if (other is! NoticeThemeColors) return this;
    return NoticeThemeColors(
      unreadCardBackground: Color.lerp(
        unreadCardBackground,
        other.unreadCardBackground,
        t,
      )!,
      readCardBackground: Color.lerp(
        readCardBackground,
        other.readCardBackground,
        t,
      )!,
      unreadCardBorder: Color.lerp(
        unreadCardBorder,
        other.unreadCardBorder,
        t,
      )!,
      readCardBorder: Color.lerp(readCardBorder, other.readCardBorder, t)!,
      unreadAccentBar: Color.lerp(unreadAccentBar, other.unreadAccentBar, t)!,
      primaryText: Color.lerp(primaryText, other.primaryText, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      subtleText: Color.lerp(subtleText, other.subtleText, t)!,
      newBadgeBackground: Color.lerp(
        newBadgeBackground,
        other.newBadgeBackground,
        t,
      )!,
      newBadgeForeground: Color.lerp(
        newBadgeForeground,
        other.newBadgeForeground,
        t,
      )!,
      unreadCountBackground: Color.lerp(
        unreadCountBackground,
        other.unreadCountBackground,
        t,
      )!,
      unreadCountForeground: Color.lerp(
        unreadCountForeground,
        other.unreadCountForeground,
        t,
      )!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      classesAccent: Color.lerp(classesAccent, other.classesAccent, t)!,
      examsAccent: Color.lerp(examsAccent, other.examsAccent, t)!,
      generalAccent: Color.lerp(generalAccent, other.generalAccent, t)!,
      swipeReadBackground: Color.lerp(
        swipeReadBackground,
        other.swipeReadBackground,
        t,
      )!,
      swipeUnreadBackground: Color.lerp(
        swipeUnreadBackground,
        other.swipeUnreadBackground,
        t,
      )!,
      snackbarBackground: Color.lerp(
        snackbarBackground,
        other.snackbarBackground,
        t,
      )!,
      snackbarForeground: Color.lerp(
        snackbarForeground,
        other.snackbarForeground,
        t,
      )!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
    );
  }
}

extension NoticeThemeContextX on BuildContext {
  NoticeThemeColors get noticeColors =>
      Theme.of(this).extension<NoticeThemeColors>() ?? NoticeThemeColors.light;
}
