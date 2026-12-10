import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/offer.dart';

class Product {
  final String id;
  final String title;
  final String brand;
  final Category category;
  final String? description;
  final String? variant;
  final List<Offer> offers;

  Product({
    required this.id,
    required this.title,
    required this.brand,
    required this.category,
    this.description,
    this.variant,
    required this.offers,
  });

  Offer? get bestOffer => offers.isEmpty
      ? null
      : offers.reduce((a, b) => a.price <= b.price ? a : b);

  double? get bestPrice => bestOffer?.price;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      brand: json['brand'],
      category: Category.values.byName(json['category']),
      description: json['description'],
      variant: json['variant'],
      offers: [ for (final offer in json['offers'] ?? []) Offer.fromJson(offer)]
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'brand': brand,
        'category': category.name,
        if (description != null) 'description': description,
        if (variant != null) 'variant': variant,
        'offers': offers.map((o) => o.toJson()).toList(),
      };
}
