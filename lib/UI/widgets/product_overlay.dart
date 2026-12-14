import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/widgets/favorite_button.dart';
import 'package:komparo/UI/widgets/product_info.dart';
import 'package:komparo/UI/widgets/store_label.dart';

class ProductOverlay extends StatelessWidget {
  final Product product;
  final VoidCallback? onCompare;
  final ValueChanged<bool>? onFavoriteChanged;

  const ProductOverlay({
    super.key,
    required this.product,
    this.onCompare,
    this.onFavoriteChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (product.imageUrl != null)
          Positioned.fill(
            child: ShaderMask(
              blendMode: BlendMode.dstIn,
              shaderCallback: (rect) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment(0, 0.7),
                colors: [Colors.transparent, Colors.black],
                stops: [0.1, 0.8],
              ).createShader(rect),
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                  sigmaX: 12,
                  sigmaY: 12,
                  tileMode: TileMode.clamp,
                ),
                child: Image.network(product.imageUrl!, fit: BoxFit.cover),
              ),
            ),
          ),
        Positioned(
          left: 20,
          right: 16,
          bottom: 16,
          child: ProductInfo(
            product: product,
            trailing: OutlinedButton.icon(
              onPressed: onCompare ?? () {},
              icon: const Icon(Icons.chevron_right_rounded, size: 18),
              iconAlignment: IconAlignment.end,
              label: const Text('Confronta'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white38),
                padding: const EdgeInsets.only(left: 14, right: 8),
                minimumSize: const Size(0, 40),
                textStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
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
          child: FavoriteButton(onChanged: onFavoriteChanged),
        ),
      ],
    );
  }
}
