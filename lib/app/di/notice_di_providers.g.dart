// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_di_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticeLocalDataSource)
final noticeLocalDataSourceProvider = NoticeLocalDataSourceProvider._();

final class NoticeLocalDataSourceProvider
    extends
        $FunctionalProvider<
          NoticeLocalDataSource,
          NoticeLocalDataSource,
          NoticeLocalDataSource
        >
    with $Provider<NoticeLocalDataSource> {
  NoticeLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeLocalDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<NoticeLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeLocalDataSource create(Ref ref) {
    return noticeLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeLocalDataSource>(value),
    );
  }
}

String _$noticeLocalDataSourceHash() =>
    r'7fd1b762e7398846e0ff959c83791a24b047c9f7';

@ProviderFor(noticeMockApi)
final noticeMockApiProvider = NoticeMockApiProvider._();

final class NoticeMockApiProvider
    extends $FunctionalProvider<NoticeMockApi, NoticeMockApi, NoticeMockApi>
    with $Provider<NoticeMockApi> {
  NoticeMockApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeMockApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeMockApiHash();

  @$internal
  @override
  $ProviderElement<NoticeMockApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeMockApi create(Ref ref) {
    return noticeMockApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeMockApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeMockApi>(value),
    );
  }
}

String _$noticeMockApiHash() => r'95e739c350f6b3b5561d5a11f9ea05e93c848b66';

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'9a8f9b57e6953c37f1f4312fcc103aa841e9e6f8';

@ProviderFor(getNoticesUseCase)
final getNoticesUseCaseProvider = GetNoticesUseCaseProvider._();

final class GetNoticesUseCaseProvider
    extends $FunctionalProvider<GetNotices, GetNotices, GetNotices>
    with $Provider<GetNotices> {
  GetNoticesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNoticesUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNoticesUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetNotices> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetNotices create(Ref ref) {
    return getNoticesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNotices value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNotices>(value),
    );
  }
}

String _$getNoticesUseCaseHash() => r'51957612fbc1c026874db6c58cfa5fb0c6b10868';

@ProviderFor(markNoticeAsReadUseCase)
final markNoticeAsReadUseCaseProvider = MarkNoticeAsReadUseCaseProvider._();

final class MarkNoticeAsReadUseCaseProvider
    extends
        $FunctionalProvider<
          MarkNoticeAsRead,
          MarkNoticeAsRead,
          MarkNoticeAsRead
        >
    with $Provider<MarkNoticeAsRead> {
  MarkNoticeAsReadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markNoticeAsReadUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markNoticeAsReadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkNoticeAsRead> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MarkNoticeAsRead create(Ref ref) {
    return markNoticeAsReadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkNoticeAsRead value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkNoticeAsRead>(value),
    );
  }
}

String _$markNoticeAsReadUseCaseHash() =>
    r'03d190ae4dc17aded394adb2e2e773a1c68d3e85';

@ProviderFor(markNoticeAsUnreadUseCase)
final markNoticeAsUnreadUseCaseProvider = MarkNoticeAsUnreadUseCaseProvider._();

final class MarkNoticeAsUnreadUseCaseProvider
    extends
        $FunctionalProvider<
          MarkNoticeAsUnread,
          MarkNoticeAsUnread,
          MarkNoticeAsUnread
        >
    with $Provider<MarkNoticeAsUnread> {
  MarkNoticeAsUnreadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markNoticeAsUnreadUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markNoticeAsUnreadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkNoticeAsUnread> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkNoticeAsUnread create(Ref ref) {
    return markNoticeAsUnreadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkNoticeAsUnread value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkNoticeAsUnread>(value),
    );
  }
}

String _$markNoticeAsUnreadUseCaseHash() =>
    r'd5c5bc4415206792eb6fe0fb9c4785e634bdd9bd';

@ProviderFor(markAllAsReadUseCase)
final markAllAsReadUseCaseProvider = MarkAllAsReadUseCaseProvider._();

final class MarkAllAsReadUseCaseProvider
    extends $FunctionalProvider<MarkAllAsRead, MarkAllAsRead, MarkAllAsRead>
    with $Provider<MarkAllAsRead> {
  MarkAllAsReadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAllAsReadUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAllAsReadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkAllAsRead> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MarkAllAsRead create(Ref ref) {
    return markAllAsReadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAllAsRead value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAllAsRead>(value),
    );
  }
}

String _$markAllAsReadUseCaseHash() =>
    r'3aabe1736e7449df9916718d7873e49ab38dfd60';
