import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';

class ProductOverlay extends StatelessWidget {
  final Product product;

  const ProductOverlay({super.key, required this.product});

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
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.all(75),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // nome prezzo
                Text(
                  '€ ${product.bestPrice}',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                      fontSize: 50
                  ),
                ),
                if (product.refPrice != null)
                Text(
                  '€ ${product.refPrice}',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.lineThrough,

                  ),
                ),
                Text(
                  product.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),

              ],
            ),
          ),
        ),
      ],
    );
  }
}
