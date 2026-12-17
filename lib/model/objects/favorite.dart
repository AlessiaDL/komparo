import 'package:cloud_firestore/cloud_firestore.dart';

class Favorite {
  final String productId;
  final double? targetPrice;
  final DateTime createdAt;

  Favorite({
    required this.productId,
    this.targetPrice,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Favorite.fromJson(Map<String, dynamic> json, String productId) {
    return Favorite(
      productId: productId,
      targetPrice: (json['targetPrice'] as num?)?.toDouble(),
      createdAt: (json['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() => {
        if (targetPrice != null) 'targetPrice': targetPrice,
        'createdAt': Timestamp.fromDate(createdAt),
      };
}
