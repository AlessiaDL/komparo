import 'package:flutter/material.dart';
import 'package:komparo/UI/behaviors/app_localizations.dart';
import 'package:komparo/UI/widgets/product_wishlist_card.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/favorite.dart';
import 'package:komparo/model/objects/product.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = AuthenticationManager().currentUser?.uid;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.translate('favorites')),
      ),
      body: userId == null
          ? const Center(child: Text('Your wishlist is empty'))
          : StreamBuilder<List<Favorite>>(
              stream: DatabaseManager().watchFavorites(userId),
              builder: (context, favoritesSnapshot) {
                final favorites = favoritesSnapshot.data ?? [];
                return StreamBuilder<List<Product>>(
                  stream: DatabaseManager().watchProducts(),
                  builder: (context, productsSnapshot) {
                    final products = productsSnapshot.data ?? [];
                    final items = [
                      for (final favorite in favorites)
                        for (final product in products)
                          if (product.id == favorite.productId) product,
                    ];
                    return _buildGrid(userId, items);
                  },
                );
              },
            ),
    );
  }

  Widget _buildGrid(String userId, List<Product> items) {
    if (items.isEmpty) {
      return const Center(child: Text('Your wishlist is empty'));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final item = items[i];
        return Stack(
          children: [
            Positioned.fill(child: ProductWishlistCard(product: item)),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                tooltip: 'Remove from favorites',
                icon: const Icon(Icons.favorite, color: Colors.red),
                onPressed: () => DatabaseManager().toggleFavorite(userId, item.id, true),
              ),
            ),
          ],
        );
      },
    );
  }
}
