import 'package:flutter_test/flutter_test.dart';
import 'package:notice_assesment/core/theme/app_colors.dart';
import 'package:notice_assesment/core/theme/app_theme.dart';

void main() {
  test('Notice 101 themes configure exact brief palette colors', () {
    final light = AppTheme.lightTheme;
    final dark = AppTheme.darkTheme;

    expect(light.colorScheme.primary, AppColors.primary);
    expect(light.colorScheme.error, AppColors.error);
    expect(light.colorScheme.onSurface, AppColors.darkText);
    expect(
      light.extension<NoticeThemeColors>()?.unreadCardBackground,
      AppColors.lightBackground,
    );
    expect(dark.extension<NoticeThemeColors>(), isNotNull);
  });
}
