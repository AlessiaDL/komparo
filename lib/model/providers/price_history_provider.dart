import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/price_point.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'price_history_provider.g.dart';

@riverpod
Stream<List<PricePoint>> priceHistory(Ref ref, String productId, int days) {
  return DatabaseManager().watchPriceHistory(productId, days);
}
