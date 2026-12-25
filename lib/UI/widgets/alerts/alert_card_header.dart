import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/alerts/bell_icon.dart';
import 'package:komparo/UI/widgets/common/store_logo.dart';
import 'package:komparo/UI/widgets/products/product_thumbnail.dart';
import 'package:komparo/model/objects/product.dart';

class AlertCardHeader extends StatelessWidget {
  final Product product;
  final VoidCallback? onRemove;

  const AlertCardHeader({
    super.key,
    required this.product,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: scheme.outline.withValues(alpha: 0.5),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: ProductThumbnail(
              product: product,
              size: 92,
              radius: 18,
              iconSize: 48,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 16, 4, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.inverseSurface,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    'in attesa',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: scheme.secondary,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  product.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                if (product.bestOffer != null) ...[
                  Text(
                    'Miglior prezzo da',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  StoreLogo(store: product.bestOffer!.store),
                ],
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: IconButton(
            tooltip: 'Disattiva avviso',
            icon: const BellIcon(filled: true),
            onPressed: onRemove,
          ),
        ),
      ],
    );
  }
}
