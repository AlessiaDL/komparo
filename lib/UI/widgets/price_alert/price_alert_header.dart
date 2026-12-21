import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';

class PriceAlertHeader extends StatelessWidget {
  final Product product;

  const PriceAlertHeader({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final placeholder = Center(
      child: Icon(
        Icons.image_not_supported_outlined,
        size: 48,
        color: scheme.onSurfaceVariant,
      ),
    );

    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 60,
            height: 60,
            color: scheme.surfaceContainerHighest,
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: scheme.outline, width: 1.0),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.45),
                  Colors.white.withValues(alpha: 0.0),
                ],
                stops: const [0.0, 0.5],
              ),
            ),
            child: product.imageUrl != null
                ? Image.network(
                    product.imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => placeholder,
                  )
                : placeholder,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            product.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
