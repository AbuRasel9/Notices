import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';
import '../providers/notice_provider.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_category_filter.dart';
import '../widgets/notice_debug_sheet.dart';
import '../widgets/notice_empty_state.dart';
import '../widgets/notice_error_state.dart';
import '../widgets/notice_skeleton.dart';
import '../widgets/notice_snackbar.dart';
import '../widgets/notice_unread_badge.dart';

/// Main single-screen notice board for Notice 101.
/// Strictly imports only presentation/domain/core modules — never data layer.
class NoticeScreen extends ConsumerWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncBoard = ref.watch(noticeBoardProvider);
    final notifier = ref.read(noticeBoardProvider.notifier);

    ref.listen<AsyncValue<NoticeBoardState>>(noticeBoardProvider, (
      previous,
      next,
    ) {
      final previousEventId = previous?.asData?.value.feedbackEvent?.id;
      final event = next.asData?.value.feedbackEvent;
      if (event == null || event.id == previousEventId) return;

      _handleFeedbackEvent(context, ref, event);
      notifier.clearFeedbackEvent(event.id);
    });

    final boardState = asyncBoard.asData?.value;
    final unreadCount = boardState?.unreadCount ?? 0;
    final canMarkAllRead =
        boardState != null &&
        boardState.hasUnread &&
        !boardState.isMarkingAllRead &&
        boardState.pendingNoticeIds.isEmpty;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.md,
        title: GestureDetector(
          onLongPress: () => NoticeDebugSheet.show(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Flexible(
                child: Text(
                  'notices.title'.tr(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (boardState != null) ...<Widget>[
                const SizedBox(width: AppSpacing.xs),
                NoticeUnreadBadge(unreadCount: unreadCount),
              ],
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            key: const Key('mark_all_read_button'),
            onPressed: canMarkAllRead ? notifier.markAllAsRead : null,
            child: Text('notices.mark_all_read'.tr()),
          ),
          _LanguageSwitcherButton(
            key: const Key('language_switcher_button'),
            onToggle: () {
              final nextLocale = context.locale.languageCode == 'bn'
                  ? AppConstants.enLocale
                  : AppConstants.bnLocale;
              context.setLocale(nextLocale);
            },
          ),
          IconButton(
            key: const Key('debug_tools_button'),
            tooltip: 'notices.accessibility.debug_tools'.tr(),
            onPressed: () => NoticeDebugSheet.show(context),
            icon: const Icon(Icons.tune_rounded, size: 21),
          ),
          const SizedBox(width: AppSpacing.xxs),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(height: AppSpacing.xs),
                NoticeCategoryFilter(
                  readFilter: boardState?.readFilter ?? NoticeReadFilter.all,
                  selectedCategory: boardState?.selectedCategory,
                  unreadCount: unreadCount,
                  onReadFilterChanged: notifier.setReadFilter,
                  onCategorySelected: notifier.selectCategory,
                ),
                const SizedBox(height: AppSpacing.sm),
                Expanded(
                  child: asyncBoard.when(
                    loading: () => const NoticeSkeleton(),
                    error: (_, _) =>
                        NoticeErrorState(onRetry: notifier.retryLoad),
                    data: (state) => _NoticeBoardBody(
                      state: state,
                      onRefresh: notifier.refresh,
                      onNoticeTap: notifier.onNoticeTapped,
                      onSwipeToggle: notifier.toggleNoticeReadBySwipe,
                      onAttachmentTap: (notice) =>
                          _openAttachment(context, notice),
                      onResetFilters: () {
                        notifier.selectCategory(null);
                        notifier.setReadFilter(NoticeReadFilter.all);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleFeedbackEvent(
    BuildContext context,
    WidgetRef ref,
    NoticeFeedbackEvent event,
  ) {
    final notifier = ref.read(noticeBoardProvider.notifier);

    switch (event.type) {
      case NoticeFeedbackType.markReadFailed:
        NoticeSnackbar.show(
          context,
          message: 'notices.snackbar.mark_read_failed'.tr(),
          actionLabel: 'notices.snackbar.retry'.tr(),
          isError: true,
          onAction: () {
            final id = event.noticeId;
            if (id != null) notifier.markNoticeAsRead(id);
          },
        );
      case NoticeFeedbackType.markUnreadFailed:
        NoticeSnackbar.show(
          context,
          message: 'notices.snackbar.mark_unread_failed'.tr(),
          actionLabel: 'notices.snackbar.retry'.tr(),
          isError: true,
          onAction: () {
            final id = event.noticeId;
            if (id != null) notifier.markNoticeAsUnread(id);
          },
        );
      case NoticeFeedbackType.markAllFailed:
        NoticeSnackbar.show(
          context,
          message: 'notices.snackbar.mark_all_failed'.tr(),
          actionLabel: 'notices.snackbar.retry'.tr(),
          isError: true,
          onAction: notifier.markAllAsRead,
        );
      case NoticeFeedbackType.swipedToRead:
        NoticeSnackbar.show(
          context,
          message: 'notices.snackbar.marked_read'.tr(),
          actionLabel: 'notices.snackbar.undo'.tr(),
          onAction: () {
            final id = event.noticeId;
            if (id != null) notifier.markNoticeAsUnread(id);
          },
        );
      case NoticeFeedbackType.swipedToUnread:
        NoticeSnackbar.show(
          context,
          message: 'notices.snackbar.marked_unread'.tr(),
          actionLabel: 'notices.snackbar.undo'.tr(),
          onAction: () {
            final id = event.noticeId;
            if (id != null) notifier.markNoticeAsRead(id);
          },
        );
      case NoticeFeedbackType.markedAllRead:
        NoticeSnackbar.show(
          context,
          message: 'notices.snackbar.marked_all_read'.tr(),
        );
    }
  }

  Future<void> _openAttachment(BuildContext context, Notice notice) async {
    final rawUrl = notice.attachmentUrl;
    if (rawUrl == null || rawUrl.trim().isEmpty) return;

    final label = notice.localizedAttachmentLabel(context.locale) ?? rawUrl;
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) {
      NoticeSnackbar.show(
        context,
        message: 'notices.snackbar.attachment_failed'.tr(),
        isError: true,
      );
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!context.mounted) return;
      if (launched) {
        NoticeSnackbar.show(
          context,
          message: 'notices.snackbar.attachment_opened'.tr(
            args: <String>[label],
          ),
        );
      } else {
        NoticeSnackbar.show(
          context,
          message: 'notices.snackbar.attachment_failed'.tr(),
          isError: true,
        );
      }
    } catch (_) {
      if (!context.mounted) return;
      NoticeSnackbar.show(
        context,
        message: 'notices.snackbar.attachment_failed'.tr(),
        isError: true,
      );
    }
  }
}

class _NoticeBoardBody extends StatelessWidget {
  const _NoticeBoardBody({
    required this.state,
    required this.onRefresh,
    required this.onNoticeTap,
    required this.onSwipeToggle,
    required this.onAttachmentTap,
    required this.onResetFilters,
  });

  final NoticeBoardState state;
  final Future<void> Function() onRefresh;
  final ValueChanged<String> onNoticeTap;
  final ValueChanged<String> onSwipeToggle;
  final ValueChanged<Notice> onAttachmentTap;
  final VoidCallback onResetFilters;

  @override
  Widget build(BuildContext context) {
    final visible = state.visibleNotices;

    Widget content;
    if (state.notices.isEmpty) {
      content = const NoticeEmptyState(variant: NoticeEmptyVariant.noNotices);
    } else if (visible.isEmpty) {
      final variant = state.readFilter == NoticeReadFilter.unread
          ? NoticeEmptyVariant.allCaughtUp
          : NoticeEmptyVariant.noCategoryMatches;
      content = NoticeEmptyState(
        variant: variant,
        onResetFilter: onResetFilters,
      );
    } else {
      content = ListView.separated(
        key: const Key('notice_list_view'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.xxs,
          AppSpacing.md,
          AppSpacing.xxl,
        ),
        itemCount: visible.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          final notice = visible[index];
          return NoticeCard(
            notice: notice,
            isExpanded: state.expandedNoticeId == notice.id,
            isPending: state.isNoticePending(notice.id),
            onTap: () => onNoticeTap(notice.id),
            onSwipeToggleRead: () => onSwipeToggle(notice.id),
            onAttachmentTap: onAttachmentTap,
          );
        },
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: Theme.of(context).colorScheme.primary,
      child: content,
    );
  }
}

class _LanguageSwitcherButton extends StatelessWidget {
  const _LanguageSwitcherButton({super.key, required this.onToggle});

  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final isBn = context.locale.languageCode == 'bn';
    final colors = context.noticeColors;
    final theme = Theme.of(context);

    return Tooltip(
      message: 'notices.accessibility.switch_language'.tr(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs + 2),
        child: Material(
          color: colors.readCardBackground,
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
          child: InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                border: Border.all(color: colors.readCardBorder),
              ),
              child: Text(
                isBn ? 'EN' : 'বাং',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
