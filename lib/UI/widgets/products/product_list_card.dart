import 'package:flutter/material.dart';
import 'package:komparo/UI/pages/product_page.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/common/discount_badge.dart';
import 'package:komparo/UI/widgets/common/store_logo.dart';
import 'package:komparo/UI/widgets/products/product_thumbnail.dart';
import 'package:komparo/model/objects/product.dart';

class ProductListCard extends StatelessWidget {
  final Product product;

  const ProductListCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductPage(productId: product.id)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Stack(
                children: [
                  ProductThumbnail(
                    product: product,
                    size: 110,
                    radius: 14,
                    iconSize: 40,
                  ),
                  if (product.hasDiscount)
                    Positioned(
                      top: 6,
                      left: 6,
                      child: DiscountBadge(discount: product.discount!),
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(child: _buildInfo(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfo(BuildContext context) {
    final theme = Theme.of(context);
    final greyStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(product.brand.toUpperCase(), style: greyStyle),
        Text(
          product.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text('da', style: greyStyle),
            Text(
              product.bestPrice?.toEuro() ?? '—',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            if (product.hasDiscount)
              Text(
                product.effectiveRefPrice!.toEuro(),
                style: greyStyle?.copyWith(
                  decoration: TextDecoration.lineThrough,
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        if (product.bestOffer != null) _buildStore(),
      ],
    );
  }

  Widget _buildStore() {
    final store = product.bestOffer!.store;
    final storeCount = product.offers.map((offer) => offer.store).toSet().length;

    return StoreLogo(
      store: store,
      label:
          '${store.displayName} · $storeCount ${storeCount == 1 ? 'negozio' : 'negozi'}',
    );
  }
}
