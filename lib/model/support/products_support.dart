import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/enumerations/product_sort.dart';
import 'package:komparo/model/objects/product.dart';

class ProductsSupport {
  static List<Product> filterByCategory(List<Product> products, Category? category) {
    if (category == null) {
      return products;
    }
    final result = <Product>[];
    for (final product in products) {
      if (product.category == category) {
        result.add(product);
      }
    }
    return result;
  }

  static List<Product> sort(List<Product> products, ProductSort sort) {
    final result = products.toList();
    if (sort == ProductSort.cheapest) {
      result.sort((a, b) => (a.bestPrice ?? double.infinity)
          .compareTo(b.bestPrice ?? double.infinity));
    }
    if (sort == ProductSort.discount) {
      result.sort((a, b) => (b.discount ?? 0).compareTo(a.discount ?? 0));
    }
    return result;
  }
}
