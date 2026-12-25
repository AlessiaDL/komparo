import 'package:flutter/material.dart';
import 'package:flutter_confetti/flutter_confetti.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/UI/widgets/alerts/alert_card.dart';
import 'package:komparo/UI/widgets/alerts/alert_reached_card.dart';
import 'package:komparo/UI/widgets/alerts/alerts_summary_row.dart';
import 'package:komparo/UI/widgets/common/app_bar_title.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/alert.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/providers/alerts_provider.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:komparo/model/providers/products_provider.dart';
import 'package:komparo/model/support/alerts_support.dart';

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

  void _removeAlert(String productId) {
    final userId = ref.read(userIdProvider)!;
    DatabaseManager().deleteAlert(userId, productId);
  }

  @override
  Widget build(BuildContext context) {
    final alertsState = ref.watch(alertsProvider);
    final productsState = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const AppBarTitle(icon: Icons.notifications_rounded, title: 'Avvisi'),
      ),
      body: _buildBody(alertsState, productsState),
    );
  }

  Widget _buildBody(
    AsyncValue<List<Alert>> alertsState,
    AsyncValue<List<Product>> productsState,
  ) {
    if (alertsState.hasError || productsState.hasError) {
      return const Center(child: Text('Impossibile caricare gli avvisi'));
    }

    final alerts = alertsState.value;
    final products = productsState.value;
    if (alerts == null || products == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return _buildContent(alerts, products);
  }

  Widget _buildContent(List<Alert> alerts, List<Product> products) {
    final items = AlertsSupport.alertProducts(alerts, products);
    final belowTargetCount = AlertsSupport.countBelowTarget(alerts, products);
    return _buildList(alerts, items, belowTargetCount);
  }

  Alert _alertOf(List<Alert> alerts, Product product) {
    return alerts.firstWhere((alert) => alert.productId == product.id);
  }

  List<Product> _reachedFirst(List<Alert> alerts, List<Product> items) {
    final reached = <Product>[];
    final waiting = <Product>[];
    for (final item in items) {
      if (AlertsSupport.isTargetReached(item, _alertOf(alerts, item).targetPrice)) {
        reached.add(item);
      } else {
        waiting.add(item);
      }
    }
    return reached + waiting;
  }

  Widget _buildList(
    List<Alert> alerts,
    List<Product> items,
    int belowTargetCount,
  ) {
    final summary = AlertsSummaryRow(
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
          child: AlertsSupport.isTargetReached(item, alert.targetPrice)
              ? AlertReachedCard(
                  product: item,
                  alert: alert,
                  onRemove: () => _removeAlert(item.id),
                )
              : AlertCard(
                  product: item,
                  targetPrice: alert.targetPrice,
                  selected: item.id == _selectedProductId,
                  onTap: () => _selectProduct(item.id),
                  onRemove: () => _removeAlert(item.id),
                ),
        );
      },
    );
  }
}
