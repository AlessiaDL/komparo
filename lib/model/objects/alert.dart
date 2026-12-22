import 'package:cloud_firestore/cloud_firestore.dart';

class Alert {
  final String productId;
  final double targetPrice;
  final DateTime createdAt;

  Alert({
    required this.productId,
    required this.targetPrice,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Alert.fromJson(Map<String, dynamic> json, String productId) {
    return Alert(
      productId: productId,
      targetPrice: (json['targetPrice'] as num).toDouble(),
      createdAt: (json['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'targetPrice': targetPrice,
        'createdAt': Timestamp.fromDate(createdAt),
      };
}
