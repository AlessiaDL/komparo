import 'package:flutter/material.dart';
import 'package:komparo/UI/aspects/komparo_theme.dart';
import 'package:komparo/UI/widgets/k_search_bar.dart';
import 'package:komparo/UI/widgets/fade_carousel.dart';
import 'package:komparo/UI/widgets/category_filter_bar.dart';
import 'package:komparo/UI/widgets/product_grid.dart';
import 'package:komparo/UI/pages/all_products_page.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/support/products_support.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Stream<List<Product>> _productsStream;
  Category? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _productsStream = DatabaseManager().watchProducts();
  }

  void _selectCategory(Category? category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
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
      body: StreamBuilder<List<Product>>(
        stream: _productsStream,
        builder: (context, snapshot) {
          final products = snapshot.data ?? [];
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
                          : '${AuthenticationManager().username}, cosa stai cercando oggi?',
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
        },
      ),
    );
  }
}