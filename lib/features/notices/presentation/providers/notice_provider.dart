import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../app/di/notice_di_providers.dart';
import '../../domain/entities/notice.dart';

part 'notice_provider.freezed.dart';
part 'notice_provider.g.dart';

/// Feedback event kinds displayed through localized snackbars.
enum NoticeFeedbackType {
  markReadFailed,
  markUnreadFailed,
  markAllFailed,
  swipedToRead,
  swipedToUnread,
  markedAllRead,
}

/// One-shot UI feedback event emitted by [NoticeBoardNotifier].
@freezed
abstract class NoticeFeedbackEvent with _$NoticeFeedbackEvent {
  const factory NoticeFeedbackEvent({
    required int id,
    required NoticeFeedbackType type,
    String? noticeId,
  }) = _NoticeFeedbackEvent;
}

/// Complete presentation state for the Notice 101 board screen.
@freezed
abstract class NoticeBoardState with _$NoticeBoardState {
  const NoticeBoardState._();

  const factory NoticeBoardState({
    required List<Notice> notices,
    @Default(NoticeReadFilter.all) NoticeReadFilter readFilter,
    NoticeCategory? selectedCategory,
    String? expandedNoticeId,
    @Default(<String>{}) Set<String> pendingNoticeIds,
    @Default(false) bool isMarkingAllRead,
    @Default(false) bool isRefreshing,
    NoticeFeedbackEvent? feedbackEvent,
  }) = _NoticeBoardState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  bool get hasUnread => unreadCount > 0;

  bool isNoticePending(String noticeId) =>
      isMarkingAllRead || pendingNoticeIds.contains(noticeId);

  /// Filtered notices respecting read filter and optional category chip.
  ///
  /// When viewing the Unread filter, a notice that was just tapped and
  /// expanded stays visible until collapsed so the student can read its body.
  List<Notice> get visibleNotices {
    return notices
        .where((notice) {
          if (readFilter == NoticeReadFilter.unread) {
            final isCurrentlyExpanded = expandedNoticeId == notice.id;
            if (notice.isRead && !isCurrentlyExpanded) {
              return false;
            }
          }
          if (selectedCategory != null && notice.category != selectedCategory) {
            return false;
          }
          return true;
        })
        .toList(growable: false);
  }
}

Duration? _noRetry(int retryCount, Object error) => null;

/// Riverpod AsyncNotifier managing notices fetching, filtering, in-place
/// expansion, optimistic read/unread updates, rollback, retry, and undo.
@Riverpod(retry: _noRetry)
class NoticeBoardNotifier extends _$NoticeBoardNotifier {
  int _feedbackCounter = 0;

  @override
  Future<NoticeBoardState> build() async {
    final notices = await ref
        .read(getNoticesUseCaseProvider)
        .call(filter: NoticeReadFilter.all);
    return NoticeBoardState(notices: notices);
  }

  /// Retries loading notices while showing skeleton placeholders.
  Future<void> retryLoad() async {
    final previous = state.asData?.value;
    state = const AsyncLoading();

    try {
      final notices = await ref
          .read(getNoticesUseCaseProvider)
          .call(filter: NoticeReadFilter.all);
      if (!ref.mounted) return;
      state = AsyncData(
        NoticeBoardState(
          notices: notices,
          readFilter: previous?.readFilter ?? NoticeReadFilter.all,
          selectedCategory: previous?.selectedCategory,
        ),
      );
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = AsyncError(error, stackTrace);
    }
  }

  /// Pull-to-refresh handler. Keeps existing filters and updates the notice list.
  /// If the mock API fails (e.g., via the fail-next-load debug switch),
  /// transitions to [AsyncError] so the Error state with Retry is displayed.
  Future<void> refresh() async {
    final current = state.asData?.value;
    if (current != null && current.isRefreshing) return;

    if (current != null) {
      state = AsyncData(current.copyWith(isRefreshing: true));
    } else {
      state = const AsyncLoading();
    }

    try {
      final notices = await ref
          .read(getNoticesUseCaseProvider)
          .call(filter: NoticeReadFilter.all);
      if (!ref.mounted) return;

      final latest = state.asData?.value ?? current;
      final preservedExpanded =
          latest?.expandedNoticeId != null &&
              notices.any((n) => n.id == latest!.expandedNoticeId)
          ? latest!.expandedNoticeId
          : null;

      state = AsyncData(
        NoticeBoardState(
          notices: notices,
          readFilter: latest?.readFilter ?? NoticeReadFilter.all,
          selectedCategory: latest?.selectedCategory,
          expandedNoticeId: preservedExpanded,
          isRefreshing: false,
        ),
      );
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = AsyncError(error, stackTrace);
    }
  }

  /// Switches between "All" and "Unread" filter tabs.
  void setReadFilter(NoticeReadFilter filter) {
    final current = state.asData?.value;
    if (current == null || current.readFilter == filter) return;

    // Collapse an already-read notice when switching to the Unread filter
    // so the unread list is immediately clean.
    String? nextExpanded = current.expandedNoticeId;
    if (filter == NoticeReadFilter.unread && nextExpanded != null) {
      final expandedNotice = current.notices.where((n) => n.id == nextExpanded);
      if (expandedNotice.isNotEmpty && expandedNotice.first.isRead) {
        nextExpanded = null;
      }
    }

    state = AsyncData(
      current.copyWith(readFilter: filter, expandedNoticeId: nextExpanded),
    );
  }

  /// Selects or clears the active category filter chip.
  void selectCategory(NoticeCategory? category) {
    final current = state.asData?.value;
    if (current == null) return;

    final nextCategory = current.selectedCategory == category ? null : category;
    state = AsyncData(current.copyWith(selectedCategory: nextCategory));
  }

  /// Handles tapping a notice card:
  /// - Expands/collapses the card in place (accordion behavior).
  /// - If the notice is unread, immediately marks it as read optimistically.
  /// - Protects against duplicate requests on rapid double-taps.
  Future<void> onNoticeTapped(String noticeId) async {
    final current = state.asData?.value;
    if (current == null) return;

    // Ignore duplicate taps while this notice is currently being saved.
    if (current.isNoticePending(noticeId)) return;

    final index = current.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1) return;

    final notice = current.notices[index];
    final isAlreadyExpanded = current.expandedNoticeId == noticeId;
    final nextExpandedId = isAlreadyExpanded ? null : noticeId;

    if (notice.isRead) {
      state = AsyncData(current.copyWith(expandedNoticeId: nextExpandedId));
      return;
    }

    // Opening an unread notice: expand in place AND optimistically mark read.
    await _updateSingleNoticeReadState(
      noticeId: noticeId,
      targetIsRead: true,
      nextExpandedId: nextExpandedId,
      emitSwipeUndoFeedback: false,
    );
  }

  /// Explicit mark-as-read entry point (used by Retry action & swipe gesture).
  Future<void> markNoticeAsRead(
    String noticeId, {
    bool fromSwipe = false,
  }) async {
    await _updateSingleNoticeReadState(
      noticeId: noticeId,
      targetIsRead: true,
      emitSwipeUndoFeedback: fromSwipe,
    );
  }

  /// Explicit mark-as-unread entry point (used by swipe gesture, undo & Retry).
  Future<void> markNoticeAsUnread(
    String noticeId, {
    bool fromSwipe = false,
  }) async {
    await _updateSingleNoticeReadState(
      noticeId: noticeId,
      targetIsRead: false,
      emitSwipeUndoFeedback: fromSwipe,
    );
  }

  /// Swipes a notice to toggle between read and unread with Undo support.
  Future<void> toggleNoticeReadBySwipe(String noticeId) async {
    final current = state.asData?.value;
    if (current == null || current.isNoticePending(noticeId)) return;

    final index = current.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1) return;

    final targetIsRead = !current.notices[index].isRead;
    await _updateSingleNoticeReadState(
      noticeId: noticeId,
      targetIsRead: targetIsRead,
      emitSwipeUndoFeedback: true,
    );
  }

  Future<void> _updateSingleNoticeReadState({
    required String noticeId,
    required bool targetIsRead,
    String? nextExpandedId,
    bool updateExpanded = false,
    required bool emitSwipeUndoFeedback,
  }) async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.isNoticePending(noticeId)) return;

    final index = current.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1) return;

    final previousNotice = current.notices[index];
    final previousIsRead = previousNotice.isRead;
    if (previousIsRead == targetIsRead) {
      if (nextExpandedId != null || updateExpanded) {
        state = AsyncData(
          current.copyWith(
            expandedNoticeId: updateExpanded
                ? nextExpandedId
                : (nextExpandedId ?? current.expandedNoticeId),
          ),
        );
      }
      return;
    }

    // 1. Optimistic update (immediate UI change + lock notice against duplicates)
    final optimisticNotices = current.notices
        .map(
          (item) =>
              item.id == noticeId ? item.copyWith(isRead: targetIsRead) : item,
        )
        .toList(growable: false);

    final nextPending = <String>{...current.pendingNoticeIds, noticeId};
    final effectiveExpandedId = nextExpandedId ?? current.expandedNoticeId;

    state = AsyncData(
      current.copyWith(
        notices: optimisticNotices,
        expandedNoticeId: effectiveExpandedId,
        pendingNoticeIds: nextPending,
      ),
    );

    // 2. Persist via mock API + local storage
    try {
      if (targetIsRead) {
        await ref.read(markNoticeAsReadUseCaseProvider).call(noticeId);
      } else {
        await ref.read(markNoticeAsUnreadUseCaseProvider).call(noticeId);
      }
      if (!ref.mounted) return;

      final latest = state.asData?.value;
      if (latest == null) return;

      final remainingPending = Set<String>.of(latest.pendingNoticeIds)
        ..remove(noticeId);

      NoticeFeedbackEvent? event;
      if (emitSwipeUndoFeedback) {
        event = _nextEvent(
          targetIsRead
              ? NoticeFeedbackType.swipedToRead
              : NoticeFeedbackType.swipedToUnread,
          noticeId: noticeId,
        );
      }

      state = AsyncData(
        latest.copyWith(
          pendingNoticeIds: remainingPending,
          feedbackEvent: event ?? latest.feedbackEvent,
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;

      // 3. Rollback only this notice's read flag while keeping other updates intact.
      final latest = state.asData?.value;
      if (latest == null) return;

      final rolledBackNotices = latest.notices
          .map(
            (item) => item.id == noticeId
                ? item.copyWith(isRead: previousIsRead)
                : item,
          )
          .toList(growable: false);

      final remainingPending = Set<String>.of(latest.pendingNoticeIds)
        ..remove(noticeId);

      state = AsyncData(
        latest.copyWith(
          notices: rolledBackNotices,
          pendingNoticeIds: remainingPending,
          feedbackEvent: _nextEvent(
            targetIsRead
                ? NoticeFeedbackType.markReadFailed
                : NoticeFeedbackType.markUnreadFailed,
            noticeId: noticeId,
          ),
        ),
      );
    }
  }

  /// Marks all unread notices as read optimistically with full state rollback
  /// on failure and duplicate-request protection.
  Future<void> markAllAsRead() async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.isMarkingAllRead ||
        current.pendingNoticeIds.isNotEmpty ||
        !current.hasUnread) {
      return;
    }

    // 1. Capture complete previous read-state snapshot for reliable rollback.
    final previousReadSnapshot = <String, bool>{
      for (final notice in current.notices) notice.id: notice.isRead,
    };
    final previousExpandedId = current.expandedNoticeId;

    // 2. Apply optimistic update immediately.
    final optimisticNotices = current.notices
        .map((notice) => notice.copyWith(isRead: true))
        .toList(growable: false);

    state = AsyncData(
      current.copyWith(
        notices: optimisticNotices,
        isMarkingAllRead: true,
        expandedNoticeId: current.readFilter == NoticeReadFilter.unread
            ? null
            : current.expandedNoticeId,
      ),
    );

    // 3. Execute mock API + local persistence.
    try {
      await ref.read(markAllAsReadUseCaseProvider).call();
      if (!ref.mounted) return;

      final latest = state.asData?.value;
      if (latest == null) return;

      state = AsyncData(
        latest.copyWith(
          isMarkingAllRead: false,
          feedbackEvent: _nextEvent(NoticeFeedbackType.markedAllRead),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;

      // 4. Roll back the entire previous read state.
      final latest = state.asData?.value;
      if (latest == null) return;

      final rolledBackNotices = latest.notices
          .map((notice) {
            final originalRead = previousReadSnapshot[notice.id];
            return originalRead == null
                ? notice
                : notice.copyWith(isRead: originalRead);
          })
          .toList(growable: false);

      state = AsyncData(
        latest.copyWith(
          notices: rolledBackNotices,
          expandedNoticeId: previousExpandedId,
          isMarkingAllRead: false,
          feedbackEvent: _nextEvent(NoticeFeedbackType.markAllFailed),
        ),
      );
    }
  }

  /// Resets persisted read states (accessible via Developer Mock API controls).
  Future<void> resetAllReadStates() async {
    await ref.read(noticeRepositoryProvider).resetLocalReadStates();
    await retryLoad();
  }

  /// Clears a consumed snackbar feedback event.
  void clearFeedbackEvent(int eventId) {
    final current = state.asData?.value;
    if (current == null || current.feedbackEvent?.id != eventId) return;
    state = AsyncData(current.copyWith(feedbackEvent: null));
  }

  NoticeFeedbackEvent _nextEvent(NoticeFeedbackType type, {String? noticeId}) {
    _feedbackCounter++;
    return NoticeFeedbackEvent(
      id: _feedbackCounter,
      type: type,
      noticeId: noticeId,
    );
  }
}
