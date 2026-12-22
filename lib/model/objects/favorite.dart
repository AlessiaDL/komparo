import 'package:cloud_firestore/cloud_firestore.dart';

class Favorite {
  final String productId;
  final DateTime createdAt;

  Favorite({
    required this.productId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Favorite.fromJson(Map<String, dynamic> json, String productId) {
    return Favorite(
      productId: productId,
      createdAt: (json['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'createdAt': Timestamp.fromDate(createdAt),
      };
}
