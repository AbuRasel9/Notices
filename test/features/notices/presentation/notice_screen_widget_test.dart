import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_assesment/app/di/notice_di_providers.dart';
import 'package:notice_assesment/core/constants/app_constants.dart';
import 'package:notice_assesment/core/storage/shared_preferences_provider.dart';
import 'package:notice_assesment/core/theme/app_theme.dart';
import 'package:notice_assesment/features/notices/domain/entities/notice.dart';
import 'package:notice_assesment/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_assesment/features/notices/presentation/screens/notice_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MapAssetLoader extends AssetLoader {
  MapAssetLoader(this._translations);

  final Map<String, Map<String, dynamic>> _translations;

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    return _translations['${locale.languageCode}-${locale.countryCode}'] ??
        _translations['en-US']!;
  }
}

class ControlledNoticeRepository implements NoticeRepository {
  ControlledNoticeRepository({
    required this.notices,
    this.loadGate,
    this.failNextLoad = false,
    this.failNextSave = false,
  });

  List<Notice> notices;
  Completer<void>? loadGate;
  bool failNextLoad;
  bool failNextSave;

  @override
  Future<List<Notice>> getNotices({
    NoticeReadFilter filter = NoticeReadFilter.all,
  }) async {
    if (loadGate != null) {
      await loadGate!.future;
    }
    if (failNextLoad) {
      failNextLoad = false;
      throw Exception('simulated_network_error');
    }
    if (filter == NoticeReadFilter.unread) {
      return notices.where((n) => !n.isRead).toList(growable: false);
    }
    return List<Notice>.unmodifiable(notices);
  }

  @override
  Future<Notice> markNoticeAsRead(String noticeId) async {
    if (failNextSave) {
      failNextSave = false;
      throw Exception('simulated_save_error');
    }
    final index = notices.indexWhere((n) => n.id == noticeId);
    final updated = notices[index].copyWith(isRead: true);
    notices = List<Notice>.of(notices)..[index] = updated;
    return updated;
  }

  @override
  Future<Notice> markNoticeAsUnread(String noticeId) async {
    if (failNextSave) {
      failNextSave = false;
      throw Exception('simulated_save_error');
    }
    final index = notices.indexWhere((n) => n.id == noticeId);
    final updated = notices[index].copyWith(isRead: false);
    notices = List<Notice>.of(notices)..[index] = updated;
    return updated;
  }

  @override
  Future<int> markAllAsRead() async {
    if (failNextSave) {
      failNextSave = false;
      throw Exception('simulated_save_all_error');
    }
    var updated = 0;
    notices = notices
        .map((n) {
          if (!n.isRead) updated++;
          return n.copyWith(isRead: true);
        })
        .toList(growable: false);
    return updated;
  }

  @override
  Future<void> resetLocalReadStates() async {}
}

List<Notice> testNotices() => const <Notice>[
  Notice(
    id: 'n_001',
    category: NoticeCategory.classes,
    titleEn: 'Class rescheduled',
    titleBn: 'ক্লাসের সময় পরিবর্তন',
    bodyEn: "Tomorrow's Math class moves from 4 PM to 5 PM.",
    bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
    publishedAt: '09:45:00',
    isRead: false,
  ),
  Notice(
    id: 'n_006',
    category: NoticeCategory.exams,
    titleEn: 'Exam routine published',
    titleBn: 'পরীক্ষার রুটিন প্রকাশিত হয়েছে',
    bodyEn: 'Download the final exam routine PDF.',
    bodyBn: 'চূড়ান্ত পরীক্ষার রুটিন ডাউনলোড করুন।',
    publishedAt: '08:30:00',
    isRead: false,
    attachmentUrl: 'https://10minuteschool.com/notices/exam-routine.pdf',
    attachmentLabelEn: 'Exam_Routine_2026.pdf',
    attachmentLabelBn: 'পরীক্ষার_রুটিন_২০২৬.pdf',
  ),
  Notice(
    id: 'n_002',
    category: NoticeCategory.general,
    titleEn: 'Holiday notice',
    titleBn: 'ছুটির বিজ্ঞপ্তি',
    bodyEn: 'Classes will be off on Monday for the national holiday.',
    bodyBn: 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
    publishedAt: '11:59:59',
    isRead: true,
  ),
];

void main() {
  late Map<String, Map<String, dynamic>> translations;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await EasyLocalization.ensureInitialized();

    final enJson = jsonDecode(
      File('assets/translations/en-US.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final bnJson = jsonDecode(
      File('assets/translations/bn-BD.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    translations = <String, Map<String, dynamic>>{
      'en-US': enJson,
      'bn-BD': bnJson,
    };
  });

  Future<void> pumpNoticeBoard(
    WidgetTester tester, {
    required ControlledNoticeRepository repo,
    Locale startLocale = AppConstants.enLocale,
    ThemeMode themeMode = ThemeMode.light,
  }) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppConstants.supportedLocales,
        path: AppConstants.translationsPath,
        fallbackLocale: AppConstants.enLocale,
        startLocale: startLocale,
        assetLoader: MapAssetLoader(translations),
        saveLocale: false,
        child: ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            noticeRepositoryProvider.overrideWithValue(repo),
          ],
          child: Builder(
            builder: (context) => MaterialApp(
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: themeMode,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              home: const NoticeScreen(),
            ),
          ),
        ),
      ),
    );
  }

  group('NoticeScreen widget tests', () {
    testWidgets('displays skeleton placeholders while loading', (tester) async {
      final loadGate = Completer<void>();
      final repo = ControlledNoticeRepository(
        notices: testNotices(),
        loadGate: loadGate,
      );

      await pumpNoticeBoard(tester, repo: repo);
      await tester.pump();

      expect(find.byKey(const Key('notice_skeleton_list')), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);

      loadGate.complete();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('notice_skeleton_list')), findsNothing);
      expect(find.text('Class rescheduled'), findsOneWidget);
    });

    testWidgets(
      'displays general empty state when repository returns no notices',
      (tester) async {
        final repo = ControlledNoticeRepository(notices: const <Notice>[]);

        await pumpNoticeBoard(tester, repo: repo);
        await tester.pumpAndSettle();

        expect(find.text('No notices yet'), findsOneWidget);
        expect(
          find.text('New notices from your school show up here'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'displays friendly Unread empty state when all notices are read',
      (tester) async {
        final readOnly = testNotices()
            .map((n) => n.copyWith(isRead: true))
            .toList();
        final repo = ControlledNoticeRepository(notices: readOnly);

        await pumpNoticeBoard(tester, repo: repo);
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('filter_chip_unread')));
        await tester.pumpAndSettle();

        expect(find.text("You're all caught up"), findsOneWidget);
      },
    );

    testWidgets(
      'displays error state on load failure and recovers when Retry is tapped',
      (tester) async {
        final repo = ControlledNoticeRepository(
          notices: testNotices(),
          failNextLoad: true,
        );

        await pumpNoticeBoard(tester, repo: repo);
        await tester.pumpAndSettle();

        expect(find.text("Couldn't load notices"), findsOneWidget);
        expect(
          find.text('Check your connection and try again.'),
          findsOneWidget,
        );

        await tester.tap(find.byKey(const Key('error_retry_button')));
        await tester.pumpAndSettle();

        expect(find.text('Class rescheduled'), findsOneWidget);
      },
    );

    testWidgets(
      'expands unread notice in place, shows attachment chip, removes New badge, and decrements unread count',
      (tester) async {
        final repo = ControlledNoticeRepository(notices: testNotices());

        await pumpNoticeBoard(tester, repo: repo);
        await tester.pumpAndSettle();

        expect(find.text('2 unread'), findsOneWidget);
        expect(find.byKey(const Key('new_badge_n_006')), findsOneWidget);

        await tester.tap(find.byKey(const Key('notice_card_n_006')));
        await tester.pumpAndSettle();

        expect(
          find.text('Download the final exam routine PDF.'),
          findsOneWidget,
        );
        expect(find.text('Exam_Routine_2026.pdf'), findsOneWidget);
        expect(find.byKey(const Key('new_badge_n_006')), findsNothing);
        expect(find.text('1 unread'), findsOneWidget);
      },
    );

    testWidgets(
      'rolls back failed save and shows friendly Retry snackbar without raw errors',
      (tester) async {
        final repo = ControlledNoticeRepository(
          notices: testNotices(),
          failNextSave: true,
        );

        await pumpNoticeBoard(tester, repo: repo);
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('notice_card_n_001')));
        await tester.pumpAndSettle();

        // Rolled back: still 2 unread + friendly snackbar with RETRY
        expect(find.text('2 unread'), findsOneWidget);
        expect(find.byKey(const Key('new_badge_n_001')), findsOneWidget);
        expect(find.text("Couldn't mark as read"), findsOneWidget);
        expect(find.text('RETRY'), findsOneWidget);
        expect(find.textContaining('Exception'), findsNothing);

        // Tap RETRY -> succeeds on second attempt.
        await tester.tap(find.text('RETRY'));
        await tester.pumpAndSettle();

        expect(find.text('1 unread'), findsOneWidget);
        expect(find.byKey(const Key('new_badge_n_001')), findsNothing);
      },
    );

    testWidgets('switches smoothly between English and Bangla localization', (
      tester,
    ) async {
      final repo = ControlledNoticeRepository(notices: testNotices());

      await pumpNoticeBoard(tester, repo: repo);
      await tester.pumpAndSettle();

      expect(find.text('Notices'), findsOneWidget);
      expect(find.text('Class rescheduled'), findsOneWidget);

      await tester.tap(find.byKey(const Key('language_switcher_button')));
      await tester.pumpAndSettle();

      expect(find.text('নোটিশ'), findsOneWidget);
      expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);
      expect(find.text('সব পড়া হয়েছে'), findsOneWidget);
    });

    testWidgets('supports Dark theme without overflow or errors', (
      tester,
    ) async {
      final repo = ControlledNoticeRepository(notices: testNotices());

      await pumpNoticeBoard(tester, repo: repo, themeMode: ThemeMode.dark);
      await tester.pumpAndSettle();

      expect(find.text('Notices'), findsOneWidget);
      expect(find.text('Class rescheduled'), findsOneWidget);
    });

    testWidgets(
      'swiping a notice marks it read and Undo restores unread state',
      (tester) async {
        final repo = ControlledNoticeRepository(notices: testNotices());

        await pumpNoticeBoard(tester, repo: repo);
        await tester.pumpAndSettle();

        expect(find.text('2 unread'), findsOneWidget);

        await tester.drag(
          find.byKey(const Key('notice_card_n_001')),
          const Offset(300, 0),
        );
        await tester.pumpAndSettle();

        expect(find.text('1 unread'), findsOneWidget);
        expect(find.text('Marked as read'), findsOneWidget);
        expect(find.text('UNDO'), findsOneWidget);

        await tester.tap(find.text('UNDO'));
        await tester.pumpAndSettle();

        expect(find.text('2 unread'), findsOneWidget);
      },
    );

    testWidgets('Mark all read rolls back on failure and succeeds on Retry', (
      tester,
    ) async {
      final repo = ControlledNoticeRepository(
        notices: testNotices(),
        failNextSave: true,
      );

      await pumpNoticeBoard(tester, repo: repo);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('mark_all_read_button')));
      await tester.pumpAndSettle();

      expect(find.text('2 unread'), findsOneWidget);
      expect(find.text("Couldn't mark all notices as read"), findsOneWidget);
      expect(find.text('RETRY'), findsOneWidget);

      await tester.tap(find.text('RETRY'));
      await tester.pumpAndSettle();

      expect(find.text('All read'), findsOneWidget);
      expect(find.text('All notices marked as read'), findsOneWidget);
    });
  });
}
