import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'products_provider.g.dart';

@Riverpod(keepAlive: true)
Stream<List<Product>> products(Ref ref) {
  return DatabaseManager().watchProducts();
}

@riverpod
Product? product(Ref ref, String id) {
  final products = ref.watch(productsProvider).value ?? [];
  for (final product in products) {
    if (product.id == id) return product;
  }
  return null;
}
