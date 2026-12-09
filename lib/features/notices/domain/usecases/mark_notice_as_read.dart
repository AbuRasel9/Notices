import '../entities/notice.dart';
import '../repositories/notice_repository.dart';

class MarkNoticeAsRead {
  const MarkNoticeAsRead(this._repository);

  final NoticeRepository _repository;

  Future<Notice> call(String noticeId) {
    return _repository.markNoticeAsRead(noticeId);
  }
}

class MarkNoticeAsUnread {
  const MarkNoticeAsUnread(this._repository);

  final NoticeRepository _repository;

  Future<Notice> call(String noticeId) {
    return _repository.markNoticeAsUnread(noticeId);
  }
}
