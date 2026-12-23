import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/app_bar_title.dart';
import 'package:komparo/UI/widgets/category_filter_bar.dart';
import 'package:komparo/UI/widgets/product_grid.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/favorite.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/support/favorites_support.dart';
import 'package:komparo/model/support/products_support.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  late Stream<List<Favorite>> _favoritesStream;
  late Stream<List<Product>> _productsStream;
  Category? _selectedCategory;

  @override
  void initState() {
    super.initState();
    final userId = AuthenticationManager().currentUser!.uid;
    _favoritesStream = DatabaseManager().watchFavorites(userId);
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
        title: const AppBarTitle(icon: Icons.favorite_rounded, title: 'Preferiti'),
      ),
      body: StreamBuilder<List<Favorite>>(
        stream: _favoritesStream,
        builder: (context, favoritesSnapshot) {
          final favorites = favoritesSnapshot.data ?? [];
          return StreamBuilder<List<Product>>(
            stream: _productsStream,
            builder: (context, productsSnapshot) {
              final products = productsSnapshot.data ?? [];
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
            },
          );
        },
      ),
    );
  }
}
