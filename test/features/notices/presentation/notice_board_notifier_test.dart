import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_assesment/app/di/notice_di_providers.dart';
import 'package:notice_assesment/features/notices/domain/entities/notice.dart';
import 'package:notice_assesment/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_assesment/features/notices/presentation/providers/notice_provider.dart';

class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository({required List<Notice> seed})
    : _notices = List<Notice>.of(seed);

  List<Notice> _notices;
  bool failNextLoad = false;
  bool failNextSave = false;
  Completer<void>? saveGate;
  int markReadCallCount = 0;
  int markUnreadCallCount = 0;
  int markAllCallCount = 0;

  @override
  Future<List<Notice>> getNotices({
    NoticeReadFilter filter = NoticeReadFilter.all,
  }) async {
    if (failNextLoad) {
      failNextLoad = false;
      throw Exception('load_failed');
    }
    if (filter == NoticeReadFilter.unread) {
      return _notices.where((n) => !n.isRead).toList(growable: false);
    }
    return List<Notice>.unmodifiable(_notices);
  }

  @override
  Future<Notice> markNoticeAsRead(String noticeId) async {
    markReadCallCount++;
    if (saveGate != null) {
      await saveGate!.future;
    }
    if (failNextSave) {
      failNextSave = false;
      throw Exception('save_failed');
    }
    final index = _notices.indexWhere((n) => n.id == noticeId);
    final updated = _notices[index].copyWith(isRead: true);
    _notices[index] = updated;
    return updated;
  }

  @override
  Future<Notice> markNoticeAsUnread(String noticeId) async {
    markUnreadCallCount++;
    if (saveGate != null) {
      await saveGate!.future;
    }
    if (failNextSave) {
      failNextSave = false;
      throw Exception('save_failed');
    }
    final index = _notices.indexWhere((n) => n.id == noticeId);
    final updated = _notices[index].copyWith(isRead: false);
    _notices[index] = updated;
    return updated;
  }

  @override
  Future<int> markAllAsRead() async {
    markAllCallCount++;
    if (saveGate != null) {
      await saveGate!.future;
    }
    if (failNextSave) {
      failNextSave = false;
      throw Exception('save_all_failed');
    }
    var count = 0;
    _notices = _notices
        .map((n) {
          if (!n.isRead) count++;
          return n.copyWith(isRead: true);
        })
        .toList(growable: false);
    return count;
  }

  @override
  Future<void> resetLocalReadStates() async {}
}

List<Notice> sampleNotices() => const <Notice>[
  Notice(
    id: 'n_001',
    category: NoticeCategory.classes,
    titleEn: 'Class rescheduled',
    titleBn: 'ক্লাসের সময় পরিবর্তন',
    bodyEn: 'Math moves to 5 PM.',
    bodyBn: 'গণিত ক্লাস ৫টায় হবে।',
    publishedAt: '09:45:00',
    isRead: false,
  ),
  Notice(
    id: 'n_002',
    category: NoticeCategory.general,
    titleEn: 'Holiday notice',
    titleBn: 'ছুটির বিজ্ঞপ্তি',
    bodyEn: 'Off on Monday.',
    bodyBn: 'সোমবার ক্লাস বন্ধ।',
    publishedAt: '11:59:59',
    isRead: true,
  ),
  Notice(
    id: 'n_003',
    category: NoticeCategory.exams,
    titleEn: 'Exam reminder',
    titleBn: 'পরীক্ষার অনুস্মারক',
    bodyEn: 'Model Test 2 tomorrow.',
    bodyBn: 'আগামীকাল মডেল টেস্ট ২।',
    publishedAt: '16:00:01',
    isRead: false,
  ),
];

void main() {
  group('NoticeBoardNotifier state management', () {
    test(
      'computes unread count accurately and filters by read & category',
      () async {
        final repo = FakeNoticeRepository(seed: sampleNotices());
        final container = ProviderContainer(
          overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(container.dispose);

        final initial = await container.read(noticeBoardProvider.future);
        expect(initial.notices, hasLength(3));
        expect(initial.unreadCount, 2);
        expect(initial.visibleNotices, hasLength(3));

        final notifier = container.read(noticeBoardProvider.notifier);
        notifier.setReadFilter(NoticeReadFilter.unread);
        expect(
          container.read(noticeBoardProvider).requireValue.visibleNotices,
          hasLength(2),
        );

        notifier.selectCategory(NoticeCategory.exams);
        final examUnread = container
            .read(noticeBoardProvider)
            .requireValue
            .visibleNotices;
        expect(examUnread, hasLength(1));
        expect(examUnread.single.id, 'n_003');
      },
    );

    test('optimistically expands and marks notice read immediately, with double-tap protection', () async {
      final repo = FakeNoticeRepository(seed: sampleNotices());
      final gate = Completer<void>();
      repo.saveGate = gate;

      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      await container.read(noticeBoardProvider.future);
      final notifier = container.read(noticeBoardProvider.notifier);

      // Fire two rapid taps before the first save completes.
      final firstTap = notifier.onNoticeTapped('n_001');
      final secondTap = notifier.onNoticeTapped('n_001');

      // Immediately updated optimistically before API resolves!
      final optimistic = container.read(noticeBoardProvider).requireValue;
      expect(optimistic.expandedNoticeId, 'n_001');
      expect(optimistic.unreadCount, 1);
      expect(
        optimistic.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isTrue,
      );
      expect(optimistic.pendingNoticeIds, contains('n_001'));

      gate.complete();
      await Future.wait(<Future<void>>[firstTap, secondTap]);

      // Double-tap protection: API called strictly once!
      expect(repo.markReadCallCount, 1);
      final settled = container.read(noticeBoardProvider).requireValue;
      expect(settled.pendingNoticeIds, isEmpty);
      expect(settled.unreadCount, 1);
    });

    test('rolls back single notice read state & unread count on failure, and retry succeeds', () async {
      final repo = FakeNoticeRepository(seed: sampleNotices())
        ..failNextSave = true;

      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      await container.read(noticeBoardProvider.future);
      final notifier = container.read(noticeBoardProvider.notifier);

      await notifier.onNoticeTapped('n_001');

      final rolledBack = container.read(noticeBoardProvider).requireValue;
      expect(
        rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );
      expect(rolledBack.unreadCount, 2);
      expect(rolledBack.feedbackEvent?.type, NoticeFeedbackType.markReadFailed);
      expect(rolledBack.feedbackEvent?.noticeId, 'n_001');

      // Retry succeeds cleanly.
      await notifier.markNoticeAsRead('n_001');
      final retried = container.read(noticeBoardProvider).requireValue;
      expect(retried.notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
      expect(retried.unreadCount, 1);
    });

    test('mark all as read updates optimistically, rolls back completely on failure, and prevents duplicate requests', () async {
      final repo = FakeNoticeRepository(seed: sampleNotices());
      final gate = Completer<void>();
      repo.saveGate = gate;
      repo.failNextSave = true;

      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      await container.read(noticeBoardProvider.future);
      final notifier = container.read(noticeBoardProvider.notifier);

      final firstCall = notifier.markAllAsRead();
      final duplicateCall = notifier.markAllAsRead();

      // Optimistic update visible immediately.
      final optimistic = container.read(noticeBoardProvider).requireValue;
      expect(optimistic.unreadCount, 0);
      expect(optimistic.isMarkingAllRead, isTrue);

      gate.complete();
      await Future.wait(<Future<void>>[firstCall, duplicateCall]);

      // Duplicate blocked + full rollback executed.
      expect(repo.markAllCallCount, 1);
      final rolledBack = container.read(noticeBoardProvider).requireValue;
      expect(rolledBack.unreadCount, 2);
      expect(rolledBack.isMarkingAllRead, isFalse);
      expect(rolledBack.feedbackEvent?.type, NoticeFeedbackType.markAllFailed);

      // Retry mark-all succeeds.
      repo.saveGate = null;
      await notifier.markAllAsRead();
      final completed = container.read(noticeBoardProvider).requireValue;
      expect(completed.unreadCount, 0);
      expect(completed.notices.every((n) => n.isRead), isTrue);
    });

    test('retryLoad recovers from initial load error', () async {
      final repo = FakeNoticeRepository(seed: sampleNotices())
        ..failNextLoad = true;

      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      // Keep provider alive across error and retry transitions.
      final sub = container.listen(noticeBoardProvider, (_, _) {});
      addTearDown(sub.close);

      await expectLater(
        container.read(noticeBoardProvider.future),
        throwsA(isA<Exception>()),
      );
      expect(container.read(noticeBoardProvider).hasError, isTrue);

      await container.read(noticeBoardProvider.notifier).retryLoad();

      final recovered = container.read(noticeBoardProvider);
      expect(recovered.hasValue, isTrue);
      expect(recovered.requireValue.notices, hasLength(3));
    });
  });
}
