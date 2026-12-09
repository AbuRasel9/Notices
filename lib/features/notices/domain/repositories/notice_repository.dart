import '../entities/notice.dart';

/// Domain contract for fetching and updating school notices.
/// Presentation code depends only on this abstraction and its use cases.
abstract interface class NoticeRepository {
  Future<List<Notice>> getNotices({
    NoticeReadFilter filter = NoticeReadFilter.all,
  });

  Future<Notice> markNoticeAsRead(String noticeId);

  Future<Notice> markNoticeAsUnread(String noticeId);

  Future<int> markAllAsRead();

  Future<void> resetLocalReadStates();
}
