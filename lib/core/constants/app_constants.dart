import 'package:flutter/material.dart';

/// Application-wide constants for Notice 101.
abstract final class AppConstants {
  static const String appName = 'Notice 101';

  // Asset paths
  static const String noticesAssetPath = 'assets/data/notices.json';
  static const String translationsPath = 'assets/translations';

  // Local storage keys
  static const String readNoticeIdsStorageKey = 'notice_101_read_states_v1';
  static const String themeModeStorageKey = 'notice_101_theme_mode_v1';

  // Routes
  static const String noticesRoutePath = '/';
  static const String noticesRouteName = 'notices';

  // Mock API timing
  /// Brief explicitly requires verifying a 5-second loading delay so skeleton
  /// placeholders remain visible during initial load / refresh.
  static const Duration defaultLoadDelay = Duration(seconds: 5);
  static const Duration shortLoadDelay = Duration(milliseconds: 500);
  static const Duration mockSaveDelay = Duration(milliseconds: 350);

  // Mock API base URL (never contacts any external server)
  static const String mockBaseUrl = 'https://mock.notice101.local';

  // Supported locales
  static const Locale enLocale = Locale('en', 'US');
  static const Locale bnLocale = Locale('bn', 'BD');
  static const List<Locale> supportedLocales = <Locale>[enLocale, bnLocale];
}
