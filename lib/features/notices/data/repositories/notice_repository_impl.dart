import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_local_data_source.dart';
import '../datasources/notice_mock_api.dart';

/// Concrete [NoticeRepository] synchronizing the Dio mock API with
/// SharedPreferences persistence so read states survive app restarts.
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required this._mockApi,
    required this._localDataSource,
  });

  final NoticeMockApi _mockApi;
  final NoticeLocalDataSource _localDataSource;

  List<Notice> _lastKnownNotices = const <Notice>[];

  @override
  Future<List<Notice>> getNotices({
    NoticeReadFilter filter = NoticeReadFilter.all,
  }) async {
    final response = await _mockApi.fetchNotices(
      unreadOnly: filter == NoticeReadFilter.unread,
    );
    final entities = response.notices
        .map((model) => model.toEntity())
        .toList(growable: false);

    if (filter == NoticeReadFilter.all) {
      _lastKnownNotices = entities;
    }
    return entities;
  }

  @override
  Future<Notice> markNoticeAsRead(String noticeId) async {
    await _mockApi.markAsRead(noticeId);
    await _localDataSource.saveReadOverride(noticeId, true);

    final updated = _findOrFallback(noticeId, isRead: true);
    _updateCachedNotice(updated);
    return updated;
  }

  @override
  Future<Notice> markNoticeAsUnread(String noticeId) async {
    await _mockApi.markAsUnread(noticeId);
    await _localDataSource.saveReadOverride(noticeId, false);

    final updated = _findOrFallback(noticeId, isRead: false);
    _updateCachedNotice(updated);
    return updated;
  }

  @override
  Future<int> markAllAsRead() async {
    final updatedCount = await _mockApi.markAllAsRead();

    // Ensure every known notice is persisted as read so state survives restart.
    final notices = _lastKnownNotices.isNotEmpty
        ? _lastKnownNotices
        : (await _mockApi.fetchNotices()).notices
              .map((m) => m.toEntity())
              .toList(growable: false);

    final overrides = <String, bool>{
      for (final notice in notices) notice.id: true,
    };
    await _localDataSource.saveReadOverrides(overrides);

    _lastKnownNotices = notices
        .map((notice) => notice.copyWith(isRead: true))
        .toList(growable: false);

    return updatedCount;
  }

  @override
  Future<void> resetLocalReadStates() async {
    await _localDataSource.clearReadOverrides();
    _mockApi.resetInMemoryState();
    _lastKnownNotices = const <Notice>[];
  }

  Notice _findOrFallback(String noticeId, {required bool isRead}) {
    for (final notice in _lastKnownNotices) {
      if (notice.id == noticeId) {
        return notice.copyWith(isRead: isRead);
      }
    }
    return Notice(
      id: noticeId,
      category: NoticeCategory.general,
      titleEn: '',
      titleBn: '',
      bodyEn: '',
      bodyBn: '',
      publishedAt: '',
      isRead: isRead,
    );
  }

  void _updateCachedNotice(Notice updated) {
    if (_lastKnownNotices.isEmpty) return;
    _lastKnownNotices = _lastKnownNotices
        .map((item) => item.id == updated.id ? updated : item)
        .toList(growable: false);
  }
}
