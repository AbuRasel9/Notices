import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_text_styles.dart';

/// Light and Dark Material 3 themes adhering to the Notice 101 palette.
abstract final class AppTheme {
  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      primaryContainer: AppColors.lightBackground,
      onPrimaryContainer: AppColors.darkText,
      secondary: Color(0xFF0E7490),
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFD6F1F7),
      onSecondaryContainer: AppColors.darkText,
      tertiary: AppColors.examsAccent,
      onTertiary: Colors.white,
      error: AppColors.error,
      onError: Colors.white,
      errorContainer: Color(0xFFFDECEC),
      onErrorContainer: Color(0xFF7F1D1D),
      surface: AppColors.lightSurface,
      onSurface: AppColors.darkText,
      surfaceContainerHighest: AppColors.lightBackground,
      onSurfaceVariant: AppColors.lightMutedText,
      outline: AppColors.lightBorder,
      outlineVariant: Color(0xFFE7F1F5),
      shadow: Color(0x140F2530),
      scrim: Color(0x660F2530),
      inverseSurface: AppColors.darkText,
      onInverseSurface: Colors.white,
      inversePrimary: AppColors.primaryDark,
    );

    final textTheme = AppTextStyles.buildTextTheme(
      primaryText: AppColors.darkText,
      mutedText: AppColors.lightMutedText,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.lightScaffold,
      textTheme: textTheme,
      extensions: const <ThemeExtension<dynamic>>[NoticeThemeColors.light],
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.lightScaffold,
        foregroundColor: AppColors.darkText,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: textTheme.headlineSmall,
        systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(
          statusBarColor: Colors.transparent,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.lightBorder,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: NoticeThemeColors.light.snackbarBackground,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: NoticeThemeColors.light.snackbarForeground,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: NoticeThemeColors.light.snackbarAction,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.lightSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.xl),
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primaryDark,
      onPrimary: Color(0xFF06202A),
      primaryContainer: AppColors.darkUnreadSurface,
      onPrimaryContainer: AppColors.darkPrimaryText,
      secondary: Color(0xFF38BDF8),
      onSecondary: Color(0xFF06202A),
      secondaryContainer: Color(0xFF163542),
      onSecondaryContainer: AppColors.darkPrimaryText,
      tertiary: AppColors.examsAccentDark,
      onTertiary: Color(0xFF2B1B02),
      error: AppColors.error,
      onError: Colors.white,
      errorContainer: Color(0xFF471B1E),
      onErrorContainer: Color(0xFFFFD6D8),
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkPrimaryText,
      surfaceContainerHighest: AppColors.darkUnreadSurface,
      onSurfaceVariant: AppColors.darkMutedText,
      outline: AppColors.darkBorder,
      outlineVariant: Color(0xFF1A2F3A),
      shadow: Color(0x40000000),
      scrim: Color(0x99000000),
      inverseSurface: AppColors.lightSurface,
      onInverseSurface: AppColors.darkText,
      inversePrimary: AppColors.primary,
    );

    final textTheme = AppTextStyles.buildTextTheme(
      primaryText: AppColors.darkPrimaryText,
      mutedText: AppColors.darkMutedText,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.darkScaffold,
      textTheme: textTheme,
      extensions: const <ThemeExtension<dynamic>>[NoticeThemeColors.dark],
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkScaffold,
        foregroundColor: AppColors.darkPrimaryText,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: textTheme.headlineSmall,
        systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(
          statusBarColor: Colors.transparent,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primaryDark,
          foregroundColor: const Color(0xFF06202A),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryDark,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.darkBorder,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: NoticeThemeColors.dark.snackbarBackground,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: NoticeThemeColors.dark.snackbarForeground,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: NoticeThemeColors.dark.snackbarAction,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.darkSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.xl),
          ),
        ),
      ),
    );
  }
}
