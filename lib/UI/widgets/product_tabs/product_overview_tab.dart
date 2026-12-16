import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/best_offer_card.dart';
import 'package:komparo/UI/widgets/product_tabs/image_container.dart';
import 'package:komparo/model/objects/product.dart';

class ProductOverviewTab extends StatelessWidget {
  final Product product;

  const ProductOverviewTab({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListView(
      children: [
        ImageContainer(product: product),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              BestOfferCard(product: product),
              const SizedBox(height: 16),
              Text(
                'Descrizione',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                product.description!,
                style: theme.textTheme.bodyMedium!
              ),
              const SizedBox(height: 90),
            ],
          ),
        ),
      ],
    );
  }
}
