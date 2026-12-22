import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/k_search_bar.dart';
import 'package:komparo/UI/widgets/fade_carousel.dart';
import 'package:komparo/UI/widgets/product_grid_card.dart';
import 'package:komparo/UI/pages/all_products_page.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/product.dart';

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

  List<Product> _filteredProducts(List<Product> products) {
    if (_selectedCategory == null) {
      return products;
    }
    final result = <Product>[];
    for (final product in products) {
      if (product.category == _selectedCategory) {
        result.add(product);
      }
    }
    return result;
  }

  IconData _categoryIcon(Category? category) {
    switch (category) {
      case null:
        return Icons.apps;
      case Category.smartphone:
        return Icons.smartphone;
      case Category.tablet:
        return Icons.tablet_mac;
      case Category.laptop:
        return Icons.laptop;
      case Category.desktop:
        return Icons.desktop_windows;
      case Category.monitor:
        return Icons.monitor;
      case Category.tv:
        return Icons.tv;
      case Category.audio:
        return Icons.headphones;
      case Category.wearable:
        return Icons.watch;
      case Category.camera:
        return Icons.photo_camera;
      case Category.gaming:
        return Icons.sports_esports;
      case Category.appliances:
        return Icons.kitchen;
      case Category.accessories:
        return Icons.cable;
    }
  }

  Widget _filterChip(String label, Category? category) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        avatar: Icon(_categoryIcon(category), size: 18, color: scheme.onSurface),
        label: Text(label),
        showCheckmark: false,
        shape: const StadiumBorder(),
        side: BorderSide(color: scheme.outline),
        backgroundColor: scheme.surfaceContainerLowest,
        selectedColor: scheme.secondary,
        labelStyle: TextStyle(
          color: scheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
        selected: _selectedCategory == category,
        onSelected: (selected) {
          setState(() {
            _selectedCategory = category;
          });
        },
      ),
    );
  }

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
        stream: _productsStream,
        builder: (context, snapshot) {
          final products = snapshot.data ?? [];
          final filteredProducts = _filteredProducts(products);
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
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    _filterChip('Tutti', null),
                    for (final category in Category.values)
                      _filterChip(category.displayName, category),
                  ],
                ),
              ),
              if (filteredProducts.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'Nessun prodotto in questa categoria',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                )
              else
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 0.68,
                  children: [
                    for (final product in filteredProducts.take(4))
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