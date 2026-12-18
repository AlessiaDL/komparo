import 'package:flutter/material.dart';
import 'package:komparo/UI/behaviors/app_localizations.dart';
import 'package:komparo/UI/widgets/favorites/favorites_summary_row.dart';
import 'package:komparo/UI/widgets/favorites/product_wishlist_card.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/favorite.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/support/favorites_support.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  String? _selectedProductId;

  void _selectProduct(String productId) {
    setState(() {
      if (_selectedProductId == productId) {
        _selectedProductId = null;
      } else {
        _selectedProductId = productId;
      }
    });
  }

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
                    final items = FavoritesSupport.favoriteProducts(
                      favorites,
                      products,
                    );
                    final belowTargetCount = FavoritesSupport.countBelowTarget(
                      favorites,
                      products,
                    );
                    return _buildList(
                      userId,
                      favorites,
                      items,
                      belowTargetCount,
                    );
                  },
                );
              },
            ),
    );
  }

  double? _targetPriceOf(List<Favorite> favorites, String productId) {
    for (final favorite in favorites) {
      if (favorite.productId == productId) {
        return favorite.targetPrice;
      }
    }
    return null;
  }

  Widget _buildList(
    String userId,
    List<Favorite> favorites,
    List<Product> items,
    int belowTargetCount,
  ) {
    final summary = FavoritesSummaryRow(
      followedCount: items.length,
      belowTargetCount: belowTargetCount,
    );

    if (items.isEmpty) {
      return ListView(
        children: [
          summary,
          const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: Text('Your wishlist is empty')),
          ),
        ],
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 8),
      itemCount: items.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) {
          return summary;
        }
        final item = items[i - 1];
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: ProductWishlistCard(
            product: item,
            targetPrice: _targetPriceOf(favorites, item.id),
            selected: item.id == _selectedProductId,
            onTap: () => _selectProduct(item.id),
            onRemove: () =>
                DatabaseManager().toggleFavorite(userId, item.id, true),
          ),
        );
      },
    );
  }
}
