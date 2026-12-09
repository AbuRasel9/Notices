import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/localization/app_locales.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';
import 'notice_filter_chip.dart';

/// Combined horizontal filter bar matching the assessment wireframe:
/// `All` | `Unread (count)` | `Classes` | `Exams` | `General`
class NoticeCategoryFilter extends StatelessWidget {
  const NoticeCategoryFilter({
    super.key,
    required this.readFilter,
    required this.selectedCategory,
    required this.unreadCount,
    required this.onReadFilterChanged,
    required this.onCategorySelected,
  });

  final NoticeReadFilter readFilter;
  final NoticeCategory? selectedCategory;
  final int unreadCount;
  final ValueChanged<NoticeReadFilter> onReadFilterChanged;
  final ValueChanged<NoticeCategory?> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final colors = context.noticeColors;
    final localizedUnreadCount = unreadCount > 0
        ? AppLocales.localizeNumber(unreadCount, locale)
        : null;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: AppSpacing.screenHorizontal,
      child: Row(
        children: <Widget>[
          NoticeFilterChip(
            key: const Key('filter_chip_all'),
            label: 'notices.filters.all'.tr(),
            selected: readFilter == NoticeReadFilter.all,
            onTap: () => onReadFilterChanged(NoticeReadFilter.all),
          ),
          const SizedBox(width: AppSpacing.xs),
          NoticeFilterChip(
            key: const Key('filter_chip_unread'),
            label: 'notices.filters.unread'.tr(),
            selected: readFilter == NoticeReadFilter.unread,
            badgeText: localizedUnreadCount,
            onTap: () => onReadFilterChanged(NoticeReadFilter.unread),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: SizedBox(
              height: 20,
              child: VerticalDivider(
                width: 1,
                thickness: 1,
                color: colors.readCardBorder,
              ),
            ),
          ),
          NoticeFilterChip(
            key: const Key('category_chip_classes'),
            label: 'notices.categories.classes'.tr(),
            icon: Icons.menu_book_rounded,
            selected: selectedCategory == NoticeCategory.classes,
            onTap: () => onCategorySelected(NoticeCategory.classes),
          ),
          const SizedBox(width: AppSpacing.xs),
          NoticeFilterChip(
            key: const Key('category_chip_exams'),
            label: 'notices.categories.exams'.tr(),
            icon: Icons.assignment_outlined,
            selected: selectedCategory == NoticeCategory.exams,
            onTap: () => onCategorySelected(NoticeCategory.exams),
          ),
          const SizedBox(width: AppSpacing.xs),
          NoticeFilterChip(
            key: const Key('category_chip_general'),
            label: 'notices.categories.general'.tr(),
            icon: Icons.campaign_outlined,
            selected: selectedCategory == NoticeCategory.general,
            onTap: () => onCategorySelected(NoticeCategory.general),
          ),
        ],
      ),
    );
  }
}
