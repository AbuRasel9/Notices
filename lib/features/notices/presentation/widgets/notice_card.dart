import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/time_formatter.dart';
import '../../domain/entities/notice.dart';

/// Displays an individual notice item with:
/// - Clear read vs unread visual distinction without relying on color alone
///   (left accent bar, "New" pill badge, bolder typography, surface elevation).
/// - In-place smooth expansion revealing the complete localized body.
/// - Optional attachment chip when a notice includes a link.
/// - Swipe-to-toggle read/unread gesture with snap-back animation.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isPending,
    required this.onTap,
    required this.onSwipeToggleRead,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isPending;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;
  final ValueChanged<Notice> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.noticeColors;
    final locale = context.locale;
    final isUnread = !notice.isRead;

    final categoryIcon = _categoryIcon(notice.category);
    final categoryAccent = _categoryAccent(notice.category, colors);
    final categoryLabel = _categoryLabel(notice.category);
    final formattedTime = TimeFormatter.formatPublishedTime(
      rawPublishedAt: notice.publishedAt,
      locale: locale,
      amLabel: 'notices.time.am'.tr(),
      pmLabel: 'notices.time.pm'.tr(),
    );

    final title = notice.localizedTitle(locale);
    final body = notice.localizedBody(locale);
    final attachmentLabel = notice.localizedAttachmentLabel(locale);

    final cardBackground = isUnread
        ? colors.unreadCardBackground
        : colors.readCardBackground;
    final cardBorder = isUnread
        ? colors.unreadCardBorder
        : colors.readCardBorder;

    return Dismissible(
      key: ValueKey<String>('dismiss_notice_${notice.id}'),
      direction: isPending
          ? DismissDirection.none
          : DismissDirection.horizontal,
      confirmDismiss: (_) async {
        onSwipeToggleRead();
        return false;
      },
      background: _SwipeActionBackground(
        alignment: Alignment.centerLeft,
        isMarkingRead: isUnread,
      ),
      secondaryBackground: _SwipeActionBackground(
        alignment: Alignment.centerRight,
        isMarkingRead: isUnread,
      ),
      child: Semantics(
        button: true,
        label:
            '${isUnread ? 'notices.accessibility.unread_notice'.tr() : 'notices.accessibility.read_notice'.tr()}, $title',
        hint: isExpanded
            ? 'notices.accessibility.collapse_notice'.tr()
            : 'notices.accessibility.expand_notice'.tr(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: cardBackground,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: cardBorder, width: isUnread ? 1.25 : 1.0),
          ),
          clipBehavior: Clip.antiAlias,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              key: Key('notice_card_${notice.id}'),
              onTap: onTap,
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Structural non-color indicator for unread notices
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: isUnread ? 4 : 0,
                      color: colors.unreadAccentBar,
                    ),
                    Expanded(
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 220),
                        opacity: isUnread ? 1.0 : 0.78,
                        child: Padding(
                          padding: AppSpacing.cardPadding,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  _CategoryIconBox(
                                    icon: categoryIcon,
                                    accentColor: categoryAccent,
                                    isUnread: isUnread,
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Expanded(
                                              child: Text(
                                                title,
                                                style:
                                                    (isUnread
                                                            ? theme
                                                                  .textTheme
                                                                  .titleMedium
                                                            : theme
                                                                  .textTheme
                                                                  .titleSmall)
                                                        ?.copyWith(
                                                          color: isUnread
                                                              ? colors
                                                                    .primaryText
                                                              : colors
                                                                    .mutedText,
                                                        ),
                                              ),
                                            ),
                                            if (isUnread) ...<Widget>[
                                              const SizedBox(
                                                width: AppSpacing.xs,
                                              ),
                                              _NewBadge(
                                                key: Key(
                                                  'new_badge_${notice.id}',
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                        const SizedBox(
                                          height: AppSpacing.xxs + 2,
                                        ),
                                        Row(
                                          children: <Widget>[
                                            Expanded(
                                              child: Text(
                                                '$formattedTime · $categoryLabel',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: theme.textTheme.bodySmall
                                                    ?.copyWith(
                                                      color: isUnread
                                                          ? colors.mutedText
                                                          : colors.subtleText,
                                                    ),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: AppSpacing.xs,
                                            ),
                                            AnimatedRotation(
                                              turns: isExpanded ? 0.5 : 0.0,
                                              duration: const Duration(
                                                milliseconds: 200,
                                              ),
                                              child: Icon(
                                                Icons
                                                    .keyboard_arrow_down_rounded,
                                                size: 20,
                                                color: colors.subtleText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              AnimatedCrossFade(
                                firstChild: const SizedBox.shrink(),
                                secondChild: Padding(
                                  padding: const EdgeInsets.only(
                                    top: AppSpacing.sm,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Divider(
                                        color: isUnread
                                            ? colors.unreadCardBorder
                                            : colors.readCardBorder,
                                      ),
                                      const SizedBox(height: AppSpacing.sm),
                                      Text(
                                        body,
                                        key: Key('notice_body_${notice.id}'),
                                        style: theme.textTheme.bodyLarge
                                            ?.copyWith(
                                              color: colors.primaryText,
                                            ),
                                      ),
                                      if (notice.hasAttachment &&
                                          attachmentLabel != null) ...<Widget>[
                                        const SizedBox(height: AppSpacing.sm),
                                        _AttachmentChip(
                                          key: Key(
                                            'notice_attachment_${notice.id}',
                                          ),
                                          label: attachmentLabel,
                                          onTap: () => onAttachmentTap(notice),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                crossFadeState: isExpanded
                                    ? CrossFadeState.showSecond
                                    : CrossFadeState.showFirst,
                                duration: const Duration(milliseconds: 220),
                                sizeCurve: Curves.easeOutCubic,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  IconData _categoryIcon(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.classes => Icons.menu_book_rounded,
      NoticeCategory.exams => Icons.assignment_outlined,
      NoticeCategory.general => Icons.campaign_outlined,
    };
  }

  Color _categoryAccent(NoticeCategory category, NoticeThemeColors colors) {
    return switch (category) {
      NoticeCategory.classes => colors.classesAccent,
      NoticeCategory.exams => colors.examsAccent,
      NoticeCategory.general => colors.generalAccent,
    };
  }

  String _categoryLabel(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.classes => 'notices.categories.classes'.tr(),
      NoticeCategory.exams => 'notices.categories.exams'.tr(),
      NoticeCategory.general => 'notices.categories.general'.tr(),
    };
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({
    required this.icon,
    required this.accentColor,
    required this.isUnread,
  });

  final IconData icon;
  final Color accentColor;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSpacing.iconBoxSize,
      height: AppSpacing.iconBoxSize,
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: isUnread ? 0.16 : 0.09),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Icon(icon, size: 21, color: accentColor),
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colors.newBadgeBackground,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Text(
        'notices.new_badge'.tr(),
        style: textTheme.labelSmall?.copyWith(
          color: colors.newBadgeForeground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final colors = context.noticeColors;

    return Semantics(
      button: true,
      label: '${'notices.accessibility.open_attachment'.tr()}: $label',
      child: Material(
        color: colors.unreadCountBackground,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              border: Border.all(color: colors.unreadCardBorder),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  Icons.attach_file_rounded,
                  size: 16,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.open_in_new_rounded,
                  size: 14,
                  color: colorScheme.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.alignment,
    required this.isMarkingRead,
  });

  final Alignment alignment;
  final bool isMarkingRead;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final theme = Theme.of(context);
    final background = isMarkingRead
        ? colors.swipeReadBackground
        : colors.swipeUnreadBackground;
    final icon = isMarkingRead
        ? Icons.mark_email_read_outlined
        : Icons.mark_email_unread_outlined;
    final label = isMarkingRead
        ? 'notices.swipe.mark_read'.tr()
        : 'notices.swipe.mark_unread'.tr();

    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: AppSpacing.xs),
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
