import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/product_page/store_card.dart';
import 'package:komparo/model/objects/product.dart';

class ProductStoresTab extends StatelessWidget {
  final Product product;

  const ProductStoresTab({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('${product.offers.length} offerte, dalla più conveniente', style: TextStyle(color: scheme.onSurfaceVariant)),
        const SizedBox(height: 10),
        for (final offer in product.offers) StoreCard(offer: offer, product:product,refPrice: product.effectiveRefPrice),
      ],
    );
  }
}
