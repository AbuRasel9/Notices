import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/localization/app_locales.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

/// Displays the live unread notice count in a calm, scannable pill badge.
class NoticeUnreadBadge extends StatelessWidget {
  const NoticeUnreadBadge({super.key, required this.unreadCount});

  final int unreadCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final textTheme = Theme.of(context).textTheme;
    final locale = context.locale;
    final hasUnread = unreadCount > 0;
    final localizedCount = AppLocales.localizeNumber(unreadCount, locale);

    final label = hasUnread
        ? 'notices.unread_count'.tr(args: <String>[localizedCount])
        : 'notices.all_caught_up_badge'.tr();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs + 2,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: hasUnread
            ? colors.unreadCountBackground
            : colors.readCardBackground,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        border: Border.all(
          color: hasUnread ? colors.unreadCardBorder : colors.readCardBorder,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (hasUnread) ...<Widget>[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: colors.unreadCountForeground,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: hasUnread
                  ? colors.unreadCountForeground
                  : colors.mutedText,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
