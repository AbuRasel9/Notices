import '../repositories/notice_repository.dart';

class MarkAllAsRead {
  const MarkAllAsRead(this._repository);

  final NoticeRepository _repository;

  Future<int> call() {
    return _repository.markAllAsRead();
  }
}
