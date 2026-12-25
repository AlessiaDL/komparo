import 'package:flutter/material.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/common/discount_badge.dart';
import 'package:komparo/model/objects/product.dart';

class BestOfferCard extends StatelessWidget{
  final Product product;

  const BestOfferCard({super.key, required this.product});
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
        return SizedBox(
          width: double.infinity,
          child: Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    'Miglior prezzo di oggi',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        product.bestPrice?.toEuro() ?? '—',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (product.hasDiscount)
                        Text(
                          product.effectiveRefPrice!.toEuro(),
                          style: TextStyle(
                            fontSize: 16,
                            color: scheme.onSurfaceVariant,
                            decoration: TextDecoration.lineThrough,
                            decorationColor: scheme.onSurfaceVariant,
                          ),
                        ),
                      if (product.hasDiscount)
                        DiscountBadge(discount: product.discount!),
                    ],
                  ),
                  if (product.hasDiscount &&
                      product.bestOffer != null) ...[
                    const SizedBox(height: 6),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text:
                            'Con ${product.bestOffer!.store.displayName} risparmi ',
                          ),
                          TextSpan(
                            text: (product.effectiveRefPrice! -
                                product.bestPrice!)
                                .toEuro(),
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const TextSpan(
                            text: ' sul prezzo di riferimento',
                          ),
                        ],
                      ),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
  }
}
