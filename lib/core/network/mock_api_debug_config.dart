import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/app_constants.dart';

part 'mock_api_debug_config.freezed.dart';
part 'mock_api_debug_config.g.dart';

/// Deterministic debug switches for demonstrating loading, error, empty,
/// and rollback flows without relying on random failures.
@freezed
abstract class MockApiDebugSettings with _$MockApiDebugSettings {
  const MockApiDebugSettings._();

  const factory MockApiDebugSettings({
    @Default(false) bool failNextLoadOnce,
    @Default(false) bool failNextSaveOnce,
    @Default(false) bool emptyNextLoadOnce,
    @Default(true) bool useFiveSecondLoadDelay,
  }) = _MockApiDebugSettings;

  Duration get effectiveLoadDelay => useFiveSecondLoadDelay
      ? AppConstants.defaultLoadDelay
      : AppConstants.shortLoadDelay;
}

/// Manages one-shot failure switches and delay configuration for the mock API.
@Riverpod(keepAlive: true)
class MockApiDebugController extends _$MockApiDebugController {
  @override
  MockApiDebugSettings build() => const MockApiDebugSettings();

  void setFailNextLoadOnce(bool value) {
    state = state.copyWith(failNextLoadOnce: value);
  }

  void setFailNextSaveOnce(bool value) {
    state = state.copyWith(failNextSaveOnce: value);
  }

  void setEmptyNextLoadOnce(bool value) {
    state = state.copyWith(emptyNextLoadOnce: value);
  }

  void setUseFiveSecondLoadDelay(bool value) {
    state = state.copyWith(useFiveSecondLoadDelay: value);
  }

  /// Returns `true` if the next load should fail, and immediately resets the flag.
  bool consumeFailNextLoad() {
    if (!state.failNextLoadOnce) return false;
    state = state.copyWith(failNextLoadOnce: false);
    return true;
  }

  /// Returns `true` if the next save should fail, and immediately resets the flag.
  bool consumeFailNextSave() {
    if (!state.failNextSaveOnce) return false;
    state = state.copyWith(failNextSaveOnce: false);
    return true;
  }

  /// Returns `true` if the next load should return an empty list, and resets it.
  bool consumeEmptyNextLoad() {
    if (!state.emptyNextLoadOnce) return false;
    state = state.copyWith(emptyNextLoadOnce: false);
    return true;
  }
}
