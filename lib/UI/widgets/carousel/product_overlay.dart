import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/widgets/carousel/product_info.dart';
import 'package:komparo/UI/widgets/carousel/store_label.dart';
import 'package:komparo/UI/widgets/products/favorite_button.dart';

class ProductOverlay extends StatelessWidget {
  final Product product;

  const ProductOverlay({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 12,
          right: 12,
          bottom: 12,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.08),
                  ),
                ),
                child: ProductInfo(product: product),
              ),
            ),
          ),
        ),
        if (product.bestOffer != null)
          Positioned(
            top: 16,
            left: 16,
            child: StoreLabel(store: product.bestOffer!.store),
          ),
        Positioned(
          top: 8,
          right: 8,
          child: FavoriteButton(productId: product.id),
        ),
      ],
    );
  }
}
