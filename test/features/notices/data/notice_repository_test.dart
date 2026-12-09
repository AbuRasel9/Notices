import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_assesment/core/constants/app_constants.dart';
import 'package:notice_assesment/core/errors/failures.dart';
import 'package:notice_assesment/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice_assesment/features/notices/data/datasources/notice_mock_api.dart';
import 'package:notice_assesment/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_assesment/features/notices/domain/entities/notice.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late String noticesSeedJson;

  setUpAll(() {
    noticesSeedJson = File('assets/data/notices.json').readAsStringSync();
  });

  NoticeRepositoryImpl buildRepository({
    required SharedPreferences prefs,
    bool Function()? consumeFailLoad,
    bool Function()? consumeFailSave,
    bool Function()? consumeEmptyLoad,
  }) {
    final local = SharedPreferencesNoticeLocalDataSource(prefs);
    final api = NoticeMockApi.create(
      loadRawJson: () async => noticesSeedJson,
      readPersistedOverrides: local.loadReadOverrides,
      hooks: NoticeMockApiHooks(
        consumeFailNextLoad: consumeFailLoad ?? () => false,
        consumeFailNextSave: consumeFailSave ?? () => false,
        consumeEmptyNextLoad: consumeEmptyLoad ?? () => false,
        getLoadDelay: () => Duration.zero,
        getSaveDelay: () => Duration.zero,
      ),
    );
    return NoticeRepositoryImpl(mockApi: api, localDataSource: local);
  }

  group('NoticeRepositoryImpl + NoticeMockApi + Local Storage', () {
    test('fetches all 12 notices via GET /notices', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final prefs = await SharedPreferences.getInstance();
      final repo = buildRepository(prefs: prefs);

      final notices = await repo.getNotices(filter: NoticeReadFilter.all);

      expect(notices, hasLength(12));
      expect(notices.first.id, 'n_001');
      expect(notices.first.titleEn, 'Class rescheduled');
      expect(notices.first.isRead, isFalse);
      expect(notices.where((n) => !n.isRead).length, 6);
    });

    test(
      'fetches only unread notices via GET /notices?filter=unread',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final prefs = await SharedPreferences.getInstance();
        final repo = buildRepository(prefs: prefs);

        final unread = await repo.getNotices(filter: NoticeReadFilter.unread);

        expect(unread, isNotEmpty);
        expect(unread.every((n) => !n.isRead), isTrue);
        expect(unread.length, 6);
      },
    );

    test('marks a single notice as read, reflects in next GET, and persists across restart', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final prefs = await SharedPreferences.getInstance();
      final repo1 = buildRepository(prefs: prefs);

      final initialAll = await repo1.getNotices();
      expect(initialAll.firstWhere((n) => n.id == 'n_001').isRead, isFalse);

      await repo1.markNoticeAsRead('n_001');

      // Next GET on same mock API reflects read state.
      final afterRead = await repo1.getNotices();
      expect(afterRead.firstWhere((n) => n.id == 'n_001').isRead, isTrue);

      // Simulate app restart with a brand new mock API + repository instance.
      final repo2 = buildRepository(prefs: prefs);
      final afterRestart = await repo2.getNotices();
      expect(afterRestart.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    });

    test(
      'marks all notices as read and persists read state across restart',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final prefs = await SharedPreferences.getInstance();
        final repo1 = buildRepository(prefs: prefs);

        await repo1.getNotices();
        final updatedCount = await repo1.markAllAsRead();
        expect(updatedCount, 6);

        final unreadAfter = await repo1.getNotices(
          filter: NoticeReadFilter.unread,
        );
        expect(unreadAfter, isEmpty);

        // Simulate restart.
        final repo2 = buildRepository(prefs: prefs);
        final restartedNotices = await repo2.getNotices();
        expect(restartedNotices.every((n) => n.isRead), isTrue);
      },
    );

    test(
      'handles corrupted SharedPreferences data gracefully without crashing',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{
          AppConstants.readNoticeIdsStorageKey: '{corrupted-json!!!',
        });
        final prefs = await SharedPreferences.getInstance();
        final repo = buildRepository(prefs: prefs);

        final notices = await repo.getNotices();
        expect(notices, hasLength(12));
        expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isFalse);
      },
    );

    test(
      'one-shot failure switches fail once and auto-reset cleanly',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final prefs = await SharedPreferences.getInstance();

        var failLoad = true;
        var failSave = true;

        final repo = buildRepository(
          prefs: prefs,
          consumeFailLoad: () {
            final current = failLoad;
            failLoad = false;
            return current;
          },
          consumeFailSave: () {
            final current = failSave;
            failSave = false;
            return current;
          },
        );

        await expectLater(
          () => repo.getNotices(),
          throwsA(isA<NoticeDataException>()),
        );

        // Auto-reset: second load succeeds.
        final notices = await repo.getNotices();
        expect(notices, hasLength(12));

        // First save fails without mutating in-memory or local storage.
        await expectLater(
          () => repo.markNoticeAsRead('n_001'),
          throwsA(isA<NoticeDataException>()),
        );
        final stillUnread = await repo.getNotices();
        expect(stillUnread.firstWhere((n) => n.id == 'n_001').isRead, isFalse);

        // Auto-reset: retry save succeeds.
        await repo.markNoticeAsRead('n_001');
        final nowRead = await repo.getNotices();
        expect(nowRead.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
      },
    );
  });
}
