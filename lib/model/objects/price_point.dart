import 'package:cloud_firestore/cloud_firestore.dart';

class PricePoint {
  final String id;
  final DateTime date;
  final double price;

  PricePoint({
    required this.id,
    required this.date,
    required this.price,
  });

  factory PricePoint.fromJson(Map<String, dynamic> json, String id) {
    return PricePoint(
      id: id,
      date: (json['date'] as Timestamp).toDate(),
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'date': Timestamp.fromDate(date),
        'price': price,
      };
}
