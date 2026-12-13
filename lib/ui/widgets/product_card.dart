import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/ui/widgets/product_overlay.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onCompare;

  const ProductCard({super.key, required this.product, this.onCompare});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Stack(
        children: [
          if (product.imageUrl != null)
            Positioned.fill(
              child: Image.network(product.imageUrl!, fit: BoxFit.cover),
            ),
          Positioned.fill(
            child: ProductOverlay(product: product, onCompare: onCompare),
          ),
        ],
      ),
    );
  }
}
