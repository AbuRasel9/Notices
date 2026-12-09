import 'package:flutter/material.dart';

/// Localization helper utilities for English and Bangla formatting.
abstract final class AppLocales {
  static const Map<String, String> _bnDigits = <String, String>{
    '0': '০',
    '1': '১',
    '2': '২',
    '3': '৩',
    '4': '৪',
    '5': '৫',
    '6': '৬',
    '7': '৭',
    '8': '৮',
    '9': '৯',
  };

  static bool isBangla(Locale locale) => locale.languageCode == 'bn';

  /// Converts ASCII digits to Bangla numerals when [locale] is Bangla.
  static String localizeNumber(Object value, Locale locale) {
    final text = value.toString();
    if (!isBangla(locale)) return text;
    final buffer = StringBuffer();
    for (var i = 0; i < text.length; i++) {
      final char = text[i];
      buffer.write(_bnDigits[char] ?? char);
    }
    return buffer.toString();
  }
}
