import 'package:flutter/material.dart';
import 'package:flutter_confetti/flutter_confetti.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/UI/widgets/alert_reached_card.dart';
import 'package:komparo/UI/widgets/app_bar_title.dart';
import 'package:komparo/UI/widgets/favorites/favorites_summary_row.dart';
import 'package:komparo/UI/widgets/favorites/product_wishlist_card.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/alert.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:komparo/model/providers/products_provider.dart';
import 'package:komparo/model/support/favorites_support.dart';

class AlertsPage extends ConsumerStatefulWidget {
  const AlertsPage({super.key});

  @override
  ConsumerState<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends ConsumerState<AlertsPage> {
  String? _selectedProductId;
  bool _coriandoliLanciati = false;

  void _lanciaCoriandoli() {
    if (_coriandoliLanciati) return;
    _coriandoliLanciati = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Confetti.launch(
        context,
        options: const ConfettiOptions(particleCount: 80, spread: 70),
      );
    });
  }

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
    final userId = ref.watch(userIdProvider);
    final productsState = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const AppBarTitle(icon: Icons.notifications_rounded, title: 'Avvisi'),
      ),
      body: userId == null
          ? const Center(child: Text('Your wishlist is empty'))
          : StreamBuilder<List<Alert>>(
              stream: DatabaseManager().watchAlerts(userId),
              builder: (context, alertsSnapshot) {
                final alerts = alertsSnapshot.data ?? [];
                return switch (productsState) {
                  AsyncData(value: final products) => _buildContent(userId, alerts, products),
                  AsyncError() => const Center(child: Text('Impossibile caricare i prodotti')),
                  _ => const Center(child: CircularProgressIndicator()),
                };
              },
            ),
    );
  }

  Widget _buildContent(String userId, List<Alert> alerts, List<Product> products) {
    final items = FavoritesSupport.alertProducts(alerts, products);
    final belowTargetCount = FavoritesSupport.countBelowTarget(alerts, products);
    return _buildList(userId, alerts, items, belowTargetCount);
  }

  Alert _alertOf(List<Alert> alerts, Product product) {
    return alerts.firstWhere((alert) => alert.productId == product.id);
  }

  bool _isReached(Alert alert, Product product) {
    final price = product.bestPrice;
    return price != null && price <= alert.targetPrice;
  }

  List<Product> _reachedFirst(List<Alert> alerts, List<Product> items) {
    final reached = <Product>[];
    final waiting = <Product>[];
    for (final item in items) {
      if (_isReached(_alertOf(alerts, item), item)) {
        reached.add(item);
      } else {
        waiting.add(item);
      }
    }
    return reached + waiting;
  }

  Widget _buildList(
    String userId,
    List<Alert> alerts,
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

    if (belowTargetCount > 0) _lanciaCoriandoli();

    final sortedItems = _reachedFirst(alerts, items);

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 8),
      itemCount: sortedItems.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) {
          return summary;
        }
        final item = sortedItems[i - 1];
        final alert = _alertOf(alerts, item);
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: _isReached(alert, item)
              ? AlertReachedCard(
                  product: item,
                  alert: alert,
                  onRemove: () => DatabaseManager().deleteAlert(userId, item.id),
                )
              : ProductWishlistCard(
                  product: item,
                  targetPrice: alert.targetPrice,
                  selected: item.id == _selectedProductId,
                  onTap: () => _selectProduct(item.id),
                  onRemove: () => DatabaseManager().deleteAlert(userId, item.id),
                ),
        );
      },
    );
  }
}
