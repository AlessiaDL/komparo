import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/UI/widgets/common/app_bar_title.dart';
import 'package:komparo/UI/widgets/common/category_filter_bar.dart';
import 'package:komparo/UI/widgets/products/product_grid.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/favorite.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:komparo/model/providers/products_provider.dart';
import 'package:komparo/model/support/favorites_support.dart';
import 'package:komparo/model/support/products_support.dart';

class FavoritesPage extends ConsumerStatefulWidget {
  const FavoritesPage({super.key});

  @override
  ConsumerState<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends ConsumerState<FavoritesPage> {
  late Stream<List<Favorite>> _favoritesStream;
  Category? _selectedCategory;

  @override
  void initState() {
    super.initState();
    final userId = ref.read(userIdProvider)!;
    _favoritesStream = DatabaseManager().watchFavorites(userId);
  }

  void _selectCategory(Category? category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final productsState = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const AppBarTitle(icon: Icons.favorite_rounded, title: 'Preferiti'),
      ),
      body: StreamBuilder<List<Favorite>>(
        stream: _favoritesStream,
        builder: (context, favoritesSnapshot) {
          final favorites = favoritesSnapshot.data ?? [];
          return switch (productsState) {
            AsyncData(value: final products) => _buildContent(favorites, products),
            AsyncError() => const Center(child: Text('Impossibile caricare i prodotti')),
            _ => const Center(child: CircularProgressIndicator()),
          };
        },
      ),
    );
  }

  Widget _buildContent(List<Favorite> favorites, List<Product> products) {
    final favoriteProducts = FavoritesSupport.favoriteProducts(favorites, products);

    if (favoriteProducts.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Text(
            'Qui troverai i prodotti che salvi con il cuore',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    final filteredProducts = ProductsSupport.filterByCategory(favoriteProducts, _selectedCategory);

    return ListView(
      padding: const EdgeInsets.all(4),
      children: [
        CategoryFilterBar(
          selectedCategory: _selectedCategory,
          onSelected: _selectCategory,
        ),
        ProductGrid(products: filteredProducts),
      ],
    );
  }
}
