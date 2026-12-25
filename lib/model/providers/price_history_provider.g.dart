// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_history_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(priceHistory)
final priceHistoryProvider = PriceHistoryFamily._();

final class PriceHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PricePoint>>,
          List<PricePoint>,
          Stream<List<PricePoint>>
        >
    with $FutureModifier<List<PricePoint>>, $StreamProvider<List<PricePoint>> {
  PriceHistoryProvider._({
    required PriceHistoryFamily super.from,
    required (String, int) super.argument,
  }) : super(
         retry: null,
         name: r'priceHistoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$priceHistoryHash();

  @override
  String toString() {
    return r'priceHistoryProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<PricePoint>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PricePoint>> create(Ref ref) {
    final argument = this.argument as (String, int);
    return priceHistory(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is PriceHistoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$priceHistoryHash() => r'4d39bf3c7be39a163e65577b1b8462acd7cc8bcf';

final class PriceHistoryFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<PricePoint>>, (String, int)> {
  PriceHistoryFamily._()
    : super(
        retry: null,
        name: r'priceHistoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PriceHistoryProvider call(String productId, int days) =>
      PriceHistoryProvider._(argument: (productId, days), from: this);

  @override
  String toString() => r'priceHistoryProvider';
}
