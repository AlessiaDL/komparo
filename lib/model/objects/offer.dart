import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:komparo/model/objects/enumerations/store.dart';

class Offer {
  final String id;
  final double price;
  final Store store;
  final String url;
  final DateTime lastCheck;

  Offer({
    required this.id,
    required this.price,
    required this.store,
    required this.url,
    required this.lastCheck,
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'],
      price: (json['price'] as num).toDouble(),
      store: Store.values.byName(json['store']),
      url: json['url'],
      lastCheck: (json['lastCheck'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'price': price,
        'store': store.name,
        'url': url,
        'lastCheck': Timestamp.fromDate(lastCheck),
      };
}
