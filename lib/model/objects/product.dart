import 'dart:math';
import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/offer.dart';


class Product {
  final String id;
  final String title;
  final String brand;
  final double? refPrice;
  final Category category;
  final String? description;
  final String? variant;
  final String? imageUrl;
  final List<Offer> offers;

  Product({
    required this.id,
    required this.title,
    required this.brand,
    required this.category,
    required this.refPrice,
    this.description,
    this.variant,
    this.imageUrl,
    required this.offers,
  });

  Offer? get bestOffer => offers.isEmpty
      ? null
      : offers.reduce((a, b) => a.price <= b.price ? a : b);

  double? get bestPrice => bestOffer?.price;

  String get categoryName => category.displayName;

  factory Product.fromJson(Map<String, dynamic> json, String id) {
    return Product(
      id: id,
      title: json['title'],
      brand: json['brand'],
      category: Category.values.byName(json['category']),
        refPrice: (json['refPrice'] as num?)?.toDouble(),
      description: json['description'],
      variant: json['variant'],
      imageUrl: json['imageUrl'],
      offers: [ for (final offer in json['offers'] ?? []) Offer.fromJson(offer)]
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'brand': brand,
        'category': category.name,
        if (refPrice != null) 'refPrice': refPrice,
        if (description != null) 'description': description,
        if (variant != null) 'variant': variant,
        if (imageUrl != null) 'imageUrl': imageUrl,
        'offers': offers.map((o) => o.toJson()).toList(),
      };
  int? get discount {
    final ref = effectiveRefPrice;
    if (bestPrice == null || ref == null || ref <= 0) return null;
    return ((ref - bestPrice!) / ref * 100).round();
  }

  bool get hasDiscount => (discount ?? 0) > 0;

  double? get effectiveRefPrice {
    if (refPrice != null) return refPrice;
    if (offers.isEmpty) return null;
    return offers.map((o)=>o.price).reduce(max);
  }

  bool matches(String query){
    final q=query.trim().toLowerCase();
    if(q.isEmpty) return true;
    return title.toLowerCase().contains(q) || brand.toLowerCase().contains(q) || category.displayName.toLowerCase().contains(q);
  }
}
