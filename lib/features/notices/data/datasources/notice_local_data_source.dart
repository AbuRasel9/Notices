import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';

/// Persists notice read-state overrides across app restarts.
abstract interface class NoticeLocalDataSource {
  /// Returns saved `noticeId -> isRead` overrides.
  /// Returns an empty map safely if data is missing or corrupted.
  Map<String, bool> loadReadOverrides();

  Future<void> saveReadOverride(String noticeId, bool isRead);

  Future<void> saveReadOverrides(Map<String, bool> overrides);

  Future<void> clearReadOverrides();
}

class SharedPreferencesNoticeLocalDataSource implements NoticeLocalDataSource {
  const SharedPreferencesNoticeLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  @override
  Map<String, bool> loadReadOverrides() {
    final raw = _prefs.getString(AppConstants.readNoticeIdsStorageKey);
    if (raw == null || raw.trim().isEmpty) {
      return <String, bool>{};
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return <String, bool>{};
      }
      final result = <String, bool>{};
      for (final entry in decoded.entries) {
        if (entry.value is bool) {
          result[entry.key] = entry.value as bool;
        }
      }
      return result;
    } on FormatException {
      return <String, bool>{};
    }
  }

  @override
  Future<void> saveReadOverride(String noticeId, bool isRead) async {
    final current = loadReadOverrides();
    current[noticeId] = isRead;
    await _prefs.setString(
      AppConstants.readNoticeIdsStorageKey,
      jsonEncode(current),
    );
  }

  @override
  Future<void> saveReadOverrides(Map<String, bool> overrides) async {
    final current = loadReadOverrides()..addAll(overrides);
    await _prefs.setString(
      AppConstants.readNoticeIdsStorageKey,
      jsonEncode(current),
    );
  }

  @override
  Future<void> clearReadOverrides() async {
    await _prefs.remove(AppConstants.readNoticeIdsStorageKey);
  }
}
