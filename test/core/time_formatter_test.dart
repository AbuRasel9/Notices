import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_assesment/core/localization/app_locales.dart';
import 'package:notice_assesment/core/utils/time_formatter.dart';

void main() {
  group('TimeFormatter & AppLocales', () {
    test('formats HH:mm:ss timestamps in English 12-hour format', () {
      expect(
        TimeFormatter.formatPublishedTime(
          rawPublishedAt: '09:45:00',
          locale: const Locale('en', 'US'),
          amLabel: 'AM',
          pmLabel: 'PM',
        ),
        '9:45 AM',
      );
      expect(
        TimeFormatter.formatPublishedTime(
          rawPublishedAt: '16:00:01',
          locale: const Locale('en', 'US'),
          amLabel: 'AM',
          pmLabel: 'PM',
        ),
        '4:00 PM',
      );
    });

    test('formats HH:mm:ss timestamps with Bangla digits in bn-BD locale', () {
      expect(
        TimeFormatter.formatPublishedTime(
          rawPublishedAt: '19:00:00',
          locale: const Locale('bn', 'BD'),
          amLabel: 'পূর্বাহ্ণ',
          pmLabel: 'অপরাহ্ণ',
        ),
        '৭:০০ অপরাহ্ণ',
      );
      expect(AppLocales.localizeNumber(12, const Locale('bn', 'BD')), '১২');
      expect(AppLocales.localizeNumber(12, const Locale('en', 'US')), '12');
    });
  });
}
