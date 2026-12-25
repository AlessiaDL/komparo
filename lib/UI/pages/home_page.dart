import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/UI/aspects/komparo_theme.dart';
import 'package:komparo/UI/widgets/common/k_search_bar.dart';
import 'package:komparo/UI/widgets/carousel/fade_carousel.dart';
import 'package:komparo/UI/widgets/common/category_filter_bar.dart';
import 'package:komparo/UI/widgets/products/product_grid.dart';
import 'package:komparo/UI/pages/all_products_page.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:komparo/model/providers/products_provider.dart';
import 'package:komparo/model/support/products_support.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  Category? _selectedCategory;

  void _selectCategory(Category? category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final username = ref.watch(usernameProvider);
    final productsState = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: KomparoTheme.lightSurface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Transform.scale(
                scale: 1.4,
                child: Image.asset('assets/images/app_icon_foreground.png'),
              ),
            ),
            const SizedBox(width: 10),
            const Flexible(
              child: Text(
                'Komparo',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
      body: switch (productsState) {
        AsyncData(value: final products) => _buildContent(username, products),
        AsyncError() => const Center(child: Text('Impossibile caricare i prodotti')),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }

  Widget _buildContent(String username, List<Product> products) {
    final filteredProducts = ProductsSupport.filterByCategory(products, _selectedCategory);

    return ListView(
      padding: const EdgeInsets.all(4),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AuthenticationManager().isGuest
                    ? 'Cosa stai cercando oggi?'
                    : '$username, cosa stai cercando oggi?',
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
        CategoryFilterBar(
          selectedCategory: _selectedCategory,
          onSelected: _selectCategory,
        ),
        ProductGrid(products: filteredProducts.take(4).toList()),
      ],
    );
  }
}
