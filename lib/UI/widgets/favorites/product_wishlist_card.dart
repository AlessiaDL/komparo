import 'package:flutter/material.dart';
import 'package:komparo/UI/pages/product_page.dart';
import 'package:komparo/UI/utils/open_link.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/gradient_button.dart';
import 'package:komparo/UI/widgets/favorites/price_drop_path.dart';
import 'package:komparo/UI/widgets/favorites/product_wishlist_header.dart';
import 'package:komparo/model/objects/product.dart';

class ProductWishlistCard extends StatelessWidget {
  final Product product;
  final double? targetPrice;
  final bool selected;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;

  const ProductWishlistCard({
    super.key,
    required this.product,
    this.targetPrice,
    this.selected = false,
    this.onTap,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: selected
            ? BorderSide(color: scheme.primary, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            WishlistProductHeader(product: product, onRemove: onRemove),
            if (targetPrice != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: PriceDropPath(
                  product: product,
                  targetPrice: targetPrice!,
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        product.bestPrice?.toEuro() ?? '—',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: scheme.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          product.bestOffer?.store.displayName ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 46),
                              foregroundColor: scheme.onSurface,
                              side: BorderSide(color: scheme.outline),
                            ),
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    ProductPage(product: product),
                              ),
                            ),
                            child: Text(
                              'Confronta negozi',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GradientButton(
                            label: 'Vai all\'offerta',
                            onPressed: product.bestOffer == null
                                ? null
                                : () =>
                                      openLink(context, product.bestOffer!.url),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
