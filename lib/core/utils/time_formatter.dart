import 'package:flutter/material.dart';

import '../localization/app_locales.dart';

/// Formats notice `published_at` strings (either `HH:mm:ss` as supplied in the
/// assessment sample JSON or full ISO-8601 timestamps) into calm, readable,
/// locale-aware labels.
abstract final class TimeFormatter {
  static String formatPublishedTime({
    required String rawPublishedAt,
    required Locale locale,
    required String amLabel,
    required String pmLabel,
  }) {
    final trimmed = rawPublishedAt.trim();
    if (trimmed.isEmpty) return '';

    // 1. Support HH:mm:ss or HH:mm (exact starter format from Assessment Brief)
    final timeOnlyMatch = RegExp(r'^(\d{1,2}):(\d{2})(?::\d{2})?$')
        .firstMatch(trimmed);
    if (timeOnlyMatch != null) {
      final hour24 = int.tryParse(timeOnlyMatch.group(1)!) ?? 0;
      final minute = int.tryParse(timeOnlyMatch.group(2)!) ?? 0;
      return _format12Hour(
        hour24: hour24,
        minute: minute,
        locale: locale,
        amLabel: amLabel,
        pmLabel: pmLabel,
      );
    }

    // 2. Fallback for full ISO-8601 timestamps
    final parsed = DateTime.tryParse(trimmed);
    if (parsed != null) {
      final local = parsed.toLocal();
      return _format12Hour(
        hour24: local.hour,
        minute: local.minute,
        locale: locale,
        amLabel: amLabel,
        pmLabel: pmLabel,
      );
    }

    return trimmed;
  }

  static String _format12Hour({
    required int hour24,
    required int minute,
    required Locale locale,
    required String amLabel,
    required String pmLabel,
  }) {
    final clampedHour = hour24.clamp(0, 23);
    final clampedMinute = minute.clamp(0, 59);
    final isPm = clampedHour >= 12;
    final hour12 = clampedHour % 12 == 0 ? 12 : clampedHour % 12;
    final minutePadded = clampedMinute.toString().padLeft(2, '0');
    final period = isPm ? pmLabel : amLabel;

    final formattedTime = AppLocales.localizeNumber(
      '$hour12:$minutePadded',
      locale,
    );
    return '$formattedTime $period';
  }
}
