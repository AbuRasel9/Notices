import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/mock_api_debug_config.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/theme_provider.dart';
import '../providers/notice_provider.dart';

/// Unobtrusive bottom sheet exposing deterministic Mock API controls
/// (one-shot load failure, one-shot save failure, empty list, loading delay)
/// plus Theme Mode and Language controls without cluttering the student board.
class NoticeDebugSheet extends ConsumerWidget {
  const NoticeDebugSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const NoticeDebugSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = context.noticeColors;
    final debugSettings = ref.watch(mockApiDebugControllerProvider);
    final debugController = ref.read(mockApiDebugControllerProvider.notifier);
    final isDark = theme.brightness == Brightness.dark;
    final currentLocale = context.locale;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text('notices.debug.title'.tr(), style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              'notices.debug.subtitle'.tr(),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.mutedText,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            SwitchListTile.adaptive(
              key: const Key('debug_switch_dark_mode'),
              contentPadding: EdgeInsets.zero,
              title: Text(
                'notices.debug.theme_mode'.tr(),
                style: theme.textTheme.titleSmall,
              ),
              value: isDark,
              onChanged: (_) => ref
                  .read(appThemeModeProvider.notifier)
                  .toggleDarkMode(isCurrentlyDark: isDark),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                'notices.debug.language'.tr(),
                style: theme.textTheme.titleSmall,
              ),
              trailing: SegmentedButton<String>(
                showSelectedIcon: false,
                segments: const <ButtonSegment<String>>[
                  ButtonSegment<String>(value: 'en', label: Text('EN')),
                  ButtonSegment<String>(value: 'bn', label: Text('বাংলা')),
                ],
                selected: <String>{currentLocale.languageCode},
                onSelectionChanged: (selection) {
                  final code = selection.first;
                  context.setLocale(
                    code == 'bn'
                        ? AppConstants.bnLocale
                        : AppConstants.enLocale,
                  );
                },
              ),
            ),
            const Divider(height: AppSpacing.lg),
            SwitchListTile.adaptive(
              key: const Key('debug_switch_fail_load'),
              contentPadding: EdgeInsets.zero,
              title: Text(
                'notices.debug.fail_next_load'.tr(),
                style: theme.textTheme.titleSmall,
              ),
              subtitle: Text(
                'notices.debug.fail_next_load_desc'.tr(),
                style: theme.textTheme.bodySmall,
              ),
              value: debugSettings.failNextLoadOnce,
              onChanged: debugController.setFailNextLoadOnce,
            ),
            SwitchListTile.adaptive(
              key: const Key('debug_switch_fail_save'),
              contentPadding: EdgeInsets.zero,
              title: Text(
                'notices.debug.fail_next_save'.tr(),
                style: theme.textTheme.titleSmall,
              ),
              subtitle: Text(
                'notices.debug.fail_next_save_desc'.tr(),
                style: theme.textTheme.bodySmall,
              ),
              value: debugSettings.failNextSaveOnce,
              onChanged: debugController.setFailNextSaveOnce,
            ),
            SwitchListTile.adaptive(
              key: const Key('debug_switch_empty_load'),
              contentPadding: EdgeInsets.zero,
              title: Text(
                'notices.debug.empty_next_load'.tr(),
                style: theme.textTheme.titleSmall,
              ),
              subtitle: Text(
                'notices.debug.empty_next_load_desc'.tr(),
                style: theme.textTheme.bodySmall,
              ),
              value: debugSettings.emptyNextLoadOnce,
              onChanged: debugController.setEmptyNextLoadOnce,
            ),
            SwitchListTile.adaptive(
              key: const Key('debug_switch_five_sec_delay'),
              contentPadding: EdgeInsets.zero,
              title: Text(
                'notices.debug.load_delay'.tr(),
                style: theme.textTheme.titleSmall,
              ),
              subtitle: Text(
                'notices.debug.load_delay_desc'.tr(),
                style: theme.textTheme.bodySmall,
              ),
              value: debugSettings.useFiveSecondLoadDelay,
              onChanged: debugController.setUseFiveSecondLoadDelay,
            ),
            const Divider(height: AppSpacing.lg),
            ListTile(
              key: const Key('debug_reset_read_states'),
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.restart_alt_rounded,
                color: theme.colorScheme.primary,
              ),
              title: Text(
                'notices.debug.reset_read_states'.tr(),
                style: theme.textTheme.titleSmall,
              ),
              subtitle: Text(
                'notices.debug.reset_read_states_desc'.tr(),
                style: theme.textTheme.bodySmall,
              ),
              onTap: () {
                Navigator.of(context).pop();
                ref.read(noticeBoardProvider.notifier).resetAllReadStates();
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('notices.debug.done'.tr()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
