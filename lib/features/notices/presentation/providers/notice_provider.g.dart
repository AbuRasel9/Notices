// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Riverpod AsyncNotifier managing notices fetching, filtering, in-place
/// expansion, optimistic read/unread updates, rollback, retry, and undo.

@ProviderFor(NoticeBoardNotifier)
final noticeBoardProvider = NoticeBoardNotifierProvider._();

/// Riverpod AsyncNotifier managing notices fetching, filtering, in-place
/// expansion, optimistic read/unread updates, rollback, retry, and undo.
final class NoticeBoardNotifierProvider
    extends $AsyncNotifierProvider<NoticeBoardNotifier, NoticeBoardState> {
  /// Riverpod AsyncNotifier managing notices fetching, filtering, in-place
  /// expansion, optimistic read/unread updates, rollback, retry, and undo.
  NoticeBoardNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'noticeBoardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardNotifierHash();

  @$internal
  @override
  NoticeBoardNotifier create() => NoticeBoardNotifier();
}

String _$noticeBoardNotifierHash() =>
    r'2cbb3b9dd090b11294237eddd0617cf1f35f893e';

/// Riverpod AsyncNotifier managing notices fetching, filtering, in-place
/// expansion, optimistic read/unread updates, rollback, retry, and undo.

abstract class _$NoticeBoardNotifier extends $AsyncNotifier<NoticeBoardState> {
  FutureOr<NoticeBoardState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticeBoardState>, NoticeBoardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeBoardState>, NoticeBoardState>,
              AsyncValue<NoticeBoardState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
