import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/favorites/favorites_summary_row.dart';
import 'package:komparo/UI/widgets/favorites/product_wishlist_card.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/price_alert.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/support/favorites_support.dart';

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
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
        title: const Text('Avvisi'),
      ),
      body: userId == null
          ? const Center(child: Text('Your wishlist is empty'))
          : StreamBuilder<List<PriceAlert>>(
              stream: DatabaseManager().watchAlerts(userId),
              builder: (context, alertsSnapshot) {
                final alerts = alertsSnapshot.data ?? [];
                return StreamBuilder<List<Product>>(
                  stream: DatabaseManager().watchProducts(),
                  builder: (context, productsSnapshot) {
                    final products = productsSnapshot.data ?? [];
                    final items = FavoritesSupport.alertProducts(
                      alerts,
                      products,
                    );
                    final belowTargetCount = FavoritesSupport.countBelowTarget(
                      alerts,
                      products,
                    );
                    return _buildList(
                      userId,
                      alerts,
                      items,
                      belowTargetCount,
                    );
                  },
                );
              },
            ),
    );
  }

  double? _targetPriceOf(List<PriceAlert> alerts, String productId) {
    for (final alert in alerts) {
      if (alert.productId == productId) {
        return alert.targetPrice;
      }
    }
    return null;
  }

  Widget _buildList(
    String userId,
    List<PriceAlert> alerts,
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
            targetPrice: _targetPriceOf(alerts, item.id),
            selected: item.id == _selectedProductId,
            onTap: () => _selectProduct(item.id),
            onRemove: () => DatabaseManager().deleteAlert(userId, item.id),
          ),
        );
      },
    );
  }
}
