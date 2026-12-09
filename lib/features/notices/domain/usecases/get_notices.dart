import '../entities/notice.dart';
import '../repositories/notice_repository.dart';

class GetNotices {
  const GetNotices(this._repository);

  final NoticeRepository _repository;

  Future<List<Notice>> call({NoticeReadFilter filter = NoticeReadFilter.all}) {
    return _repository.getNotices(filter: filter);
  }
}
