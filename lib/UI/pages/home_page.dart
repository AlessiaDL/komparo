import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/k_search_bar.dart';
import 'package:komparo/UI/widgets/fade_carousel.dart';
import 'package:komparo/UI/widgets/product_grid_card.dart';
import 'package:komparo/UI/pages/all_products_page.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/product.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:LayoutBuilder(
  builder: (context, constraints) {
    return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
        Flexible(
        child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: constraints.maxWidth * 0.4,
          maxHeight: kToolbarHeight * 0.65,
        ),
          child: Image.asset('assets/images/logo.png',
              fit: BoxFit.contain),
        ),
        ),
            const SizedBox(width:8),
          const Flexible(
            child: Text(
              'Komparo',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          ],
        );

  },
        ),
      ),
      body: StreamBuilder<List<Product>>(
        stream: DatabaseManager().watchProducts(),
        builder: (context, snapshot) {
          final products = snapshot.data ?? [];
          return ListView(
            padding: const EdgeInsets.all(4),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cosa stai cercando oggi?',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Confrontiamo i prezzi di tutti i negozi per te.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              KSearchBar(products: products),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      'In evidenza',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Gli sconti più convenienti di oggi',
                        textAlign: TextAlign.end,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              FadeCarousel(
                height: 300,
                viewportFraction: 0.85,
                products: products,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 8, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Tutti i prodotti',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AllProductsPage()),
                      ),
                      child: const Text('Vedi tutti'),
                    ),
                  ],
                ),
              ),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.68,
                children: [
                  for (final product in products.take(4))
                    ProductGridCard(product: product),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}