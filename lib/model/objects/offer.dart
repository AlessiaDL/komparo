import 'package:komparo/model/objects/enumerations/store.dart';

class Offer {
  final String id;
  final double price;
  final double? oldPrice;
  final Store store;
  final String url;
  final DateTime lastCheck;

  Offer({
    required this.id,
    required this.price,
    this.oldPrice,
    required this.store,
    required this.url,
    required this.lastCheck,
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'],
      price: (json['price'] as num).toDouble(),
      oldPrice: (json['oldPrice'] as num?)?.toDouble(),
      store: Store.values.byName(json['store']),
      url: json['url'],
      lastCheck: DateTime.parse(json['lastCheck']),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'price': price,
        if (oldPrice != null) 'oldPrice': oldPrice,
        'store': store.name,
        'url': url,
        'lastCheck': lastCheck.toIso8601String(),
      };
}
