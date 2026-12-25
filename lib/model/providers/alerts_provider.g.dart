// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alerts_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(alerts)
final alertsProvider = AlertsProvider._();

final class AlertsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Alert>>,
          List<Alert>,
          Stream<List<Alert>>
        >
    with $FutureModifier<List<Alert>>, $StreamProvider<List<Alert>> {
  AlertsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'alertsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$alertsHash();

  @$internal
  @override
  $StreamProviderElement<List<Alert>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Alert>> create(Ref ref) {
    return alerts(ref);
  }
}

String _$alertsHash() => r'6d7e009883ebdf193bfcf356cd1785473a1ff270';

@ProviderFor(alert)
final alertProvider = AlertFamily._();

final class AlertProvider extends $FunctionalProvider<Alert?, Alert?, Alert?>
    with $Provider<Alert?> {
  AlertProvider._({
    required AlertFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'alertProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$alertHash();

  @override
  String toString() {
    return r'alertProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Alert?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Alert? create(Ref ref) {
    final argument = this.argument as String;
    return alert(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Alert? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Alert?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AlertProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$alertHash() => r'0c93d3f6ee17e53c3f8ed58e0800f3be1f5ff9b6';

final class AlertFamily extends $Family
    with $FunctionalFamilyOverride<Alert?, String> {
  AlertFamily._()
    : super(
        retry: null,
        name: r'alertProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AlertProvider call(String productId) =>
      AlertProvider._(argument: productId, from: this);

  @override
  String toString() => r'alertProvider';
}
