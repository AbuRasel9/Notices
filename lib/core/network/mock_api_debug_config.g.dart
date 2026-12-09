// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_api_debug_config.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages one-shot failure switches and delay configuration for the mock API.

@ProviderFor(MockApiDebugController)
final mockApiDebugControllerProvider = MockApiDebugControllerProvider._();

/// Manages one-shot failure switches and delay configuration for the mock API.
final class MockApiDebugControllerProvider
    extends $NotifierProvider<MockApiDebugController, MockApiDebugSettings> {
  /// Manages one-shot failure switches and delay configuration for the mock API.
  MockApiDebugControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockApiDebugControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockApiDebugControllerHash();

  @$internal
  @override
  MockApiDebugController create() => MockApiDebugController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockApiDebugSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockApiDebugSettings>(value),
    );
  }
}

String _$mockApiDebugControllerHash() =>
    r'263e8c58a82d0b7eec2271891b3a2662cb85722d';

/// Manages one-shot failure switches and delay configuration for the mock API.

abstract class _$MockApiDebugController
    extends $Notifier<MockApiDebugSettings> {
  MockApiDebugSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MockApiDebugSettings, MockApiDebugSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MockApiDebugSettings, MockApiDebugSettings>,
              MockApiDebugSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
