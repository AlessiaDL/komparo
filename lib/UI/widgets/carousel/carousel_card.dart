import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/widgets/carousel/product_overlay.dart';

class CarouselCard extends StatelessWidget {
  final Product product;
  const CarouselCard({super.key, required this.product});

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
            child: ProductOverlay(product: product),
          ),
        ],
      ),
    );
  }
}
