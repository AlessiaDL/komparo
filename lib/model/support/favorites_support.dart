import 'package:komparo/model/objects/alert.dart';
import 'package:komparo/model/objects/favorite.dart';
import 'package:komparo/model/objects/price_point.dart';
import 'package:komparo/model/objects/product.dart';

class FavoritesSupport {
  static List<Product> favoriteProducts(
    List<Favorite> favorites,
    List<Product> products,
  ) {
    final result = <Product>[];
    for (final favorite in favorites) {
      for (final product in products) {
        if (product.id == favorite.productId) {
          result.add(product);
        }
      }
    }
    return result;
  }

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

  static int countBelowTarget(
    List<Alert> alerts,
    List<Product> products,
  ) {
    int count = 0;
    for (final alert in alerts) {
      for (final product in products) {
        if (product.id == alert.productId &&
            product.bestPrice != null &&
            product.bestPrice! <= alert.targetPrice) {
          count++;
        }
      }
    }
    return count;
  }

  static double? todayDiscountAmount(Product product) {
    final list = product.effectiveRefPrice;
    final today = product.bestPrice;
    if (list == null || today == null || list == 0) {
      return null;
    }
    return list - today;
  }

  static int? todayDiscountPercent(Product product) {
    final list = product.effectiveRefPrice;
    final today = product.bestPrice;
    if (list == null || today == null || list == 0) {
      return null;
    }
    return ((list - today) / list * 100).round();
  }

  static double? missingAmount(Product product, double targetPrice) {
    final today = product.bestPrice;
    if (today == null) {
      return null;
    }
    return today - targetPrice;
  }

  static int? missingPercent(Product product, double targetPrice) {
    final today = product.bestPrice;
    if (today == null || today == 0) {
      return null;
    }
    return ((today - targetPrice) / today * 100).round();
  }

  static int? targetDiscountPercent(Product product, double targetPrice) {
    final list = product.effectiveRefPrice;
    if (list == null || list == 0) {
      return null;
    }
    return ((list - targetPrice) / list * 100).round();
  }

  static double? minimumPriceLastNDays(List<PricePoint> history){
        if(history.isEmpty) {return null;}
        double minimum=history[0].price;
        for (final point in history){
          if(point.price < minimum) minimum=point.price;
        }
        return minimum;
  }

}
