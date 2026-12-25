import 'package:komparo/model/objects/alert.dart';
import 'package:komparo/model/objects/product.dart';

class AlertsSupport {
  static List<Product> alertProducts(
    List<Alert> alerts,
    List<Product> products,
  ) {
    final result = <Product>[];
    for (final alert in alerts) {
      for (final product in products) {
        if (product.id == alert.productId) {
          result.add(product);
        }
      }
    }
    return result;
  }

  static bool isTargetReached(Product product, double targetPrice) {
    final today = product.bestPrice;
    return today != null && today <= targetPrice;
  }

  static int countBelowTarget(
    List<Alert> alerts,
    List<Product> products,
  ) {
    int count = 0;
    for (final alert in alerts) {
      for (final product in products) {
        if (product.id == alert.productId && isTargetReached(product, alert.targetPrice)) {
          count++;
        }
      }
    }
    return count;
  }
}
