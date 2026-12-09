import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

enum NoticeEmptyVariant { noNotices, allCaughtUp, noCategoryMatches }

/// Calm, student-friendly empty state matching the Assessment Brief wireframes.
class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({
    super.key,
    required this.variant,
    this.onResetFilter,
  });

  final NoticeEmptyVariant variant;
  final VoidCallback? onResetFilter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.noticeColors;
    final colorScheme = theme.colorScheme;

    final (IconData icon, String title, String subtitle) = switch (variant) {
      NoticeEmptyVariant.noNotices => (
        Icons.notifications_none_rounded,
        'notices.empty.title'.tr(),
        'notices.empty.subtitle'.tr(),
      ),
      NoticeEmptyVariant.allCaughtUp => (
        Icons.check_circle_outline_rounded,
        'notices.empty.unread_title'.tr(),
        'notices.empty.unread_subtitle'.tr(),
      ),
      NoticeEmptyVariant.noCategoryMatches => (
        Icons.filter_list_off_rounded,
        'notices.empty.category_title'.tr(),
        'notices.empty.category_subtitle'.tr(),
      ),
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xxl,
                  vertical: AppSpacing.xl,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        color: colors.unreadCountBackground,
                        shape: BoxShape.circle,
                        border: Border.all(color: colors.unreadCardBorder),
                      ),
                      child: Icon(icon, size: 36, color: colorScheme.primary),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.mutedText,
                      ),
                    ),
                    if (variant == NoticeEmptyVariant.noCategoryMatches &&
                        onResetFilter != null) ...<Widget>[
                      const SizedBox(height: AppSpacing.md),
                      TextButton(
                        onPressed: onResetFilter,
                        child: Text('notices.filters.all'.tr()),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
