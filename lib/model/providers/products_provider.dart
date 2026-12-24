import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'products_provider.g.dart';

@Riverpod(keepAlive: true)
Stream<List<Product>> products(Ref ref) {
  return DatabaseManager().watchProducts();
}
