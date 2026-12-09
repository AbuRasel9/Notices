import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/mock_api_debug_config.dart';
import '../../core/storage/shared_preferences_provider.dart';
import '../../features/notices/data/datasources/notice_local_data_source.dart';
import '../../features/notices/data/datasources/notice_mock_api.dart';
import '../../features/notices/data/repositories/notice_repository_impl.dart';
import '../../features/notices/domain/repositories/notice_repository.dart';
import '../../features/notices/domain/usecases/get_notices.dart';
import '../../features/notices/domain/usecases/mark_all_as_read.dart';
import '../../features/notices/domain/usecases/mark_notice_as_read.dart';

part 'notice_di_providers.g.dart';

@Riverpod(keepAlive: true)
NoticeLocalDataSource noticeLocalDataSource(Ref ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SharedPreferencesNoticeLocalDataSource(prefs);
}

@Riverpod(keepAlive: true)
NoticeMockApi noticeMockApi(Ref ref) {
  final localDataSource = ref.watch(noticeLocalDataSourceProvider);
  return NoticeMockApi.create(
    readPersistedOverrides: localDataSource.loadReadOverrides,
    hooks: NoticeMockApiHooks(
      consumeFailNextLoad: () => ref
          .read(mockApiDebugControllerProvider.notifier)
          .consumeFailNextLoad(),
      consumeFailNextSave: () => ref
          .read(mockApiDebugControllerProvider.notifier)
          .consumeFailNextSave(),
      consumeEmptyNextLoad: () => ref
          .read(mockApiDebugControllerProvider.notifier)
          .consumeEmptyNextLoad(),
      getLoadDelay: () =>
          ref.read(mockApiDebugControllerProvider).effectiveLoadDelay,
    ),
  );
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  return NoticeRepositoryImpl(
    mockApi: ref.watch(noticeMockApiProvider),
    localDataSource: ref.watch(noticeLocalDataSourceProvider),
  );
}

@riverpod
GetNotices getNoticesUseCase(Ref ref) {
  return GetNotices(ref.watch(noticeRepositoryProvider));
}

@riverpod
MarkNoticeAsRead markNoticeAsReadUseCase(Ref ref) {
  return MarkNoticeAsRead(ref.watch(noticeRepositoryProvider));
}

@riverpod
MarkNoticeAsUnread markNoticeAsUnreadUseCase(Ref ref) {
  return MarkNoticeAsUnread(ref.watch(noticeRepositoryProvider));
}

@riverpod
MarkAllAsRead markAllAsReadUseCase(Ref ref) {
  return MarkAllAsRead(ref.watch(noticeRepositoryProvider));
}
