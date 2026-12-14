import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/discount_badge.dart';

class ProductInfo extends StatelessWidget {
  final Product product;
  final Widget? trailing;

  const ProductInfo({super.key, required this.product, this.trailing});

  static const _textShadows = [
    Shadow(color: Colors.black54, blurRadius: 8, offset: Offset(0, 1)),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.brand.toUpperCase(),
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
            shadows: _textShadows,
          ),
        ),
        const SizedBox(height: 2),

        Text(
          product.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            height: 1.2,
            shadows: _textShadows,
          ),
        ),
        const SizedBox(height: 4),

        if (product.hasDiscount)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                Text(
                  product.effectiveRefPrice!.toEuro(),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: Colors.white70,
                    decorationThickness: 2,
                    shadows: _textShadows,
                  ),
                ),
                const SizedBox(width: 8),
                DiscountBadge(discount: product.discount!),
              ],
            ),
          ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: product.bestPrice == null
                  ? const SizedBox.shrink()
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        product.bestPrice!.toEuro(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                          height: 1.1,
                          shadows: _textShadows,
                        ),
                      ),
                    ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: trailing!,
              ),
            ],
          ],
        ),
      ],
    );
  }
}
