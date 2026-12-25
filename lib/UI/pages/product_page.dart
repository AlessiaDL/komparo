import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/alert.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/providers/alerts_provider.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:komparo/model/providers/products_provider.dart';
import 'package:komparo/UI/utils/open_link.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/price_alert/price_alert_sheet.dart';
import 'package:komparo/UI/widgets/product_page/best_offer_bar.dart';
import 'package:komparo/UI/widgets/product_page/product_overview_tab.dart';
import 'package:komparo/UI/widgets/product_page/product_price_trend_tab.dart';
import 'package:komparo/UI/widgets/product_page/product_similar_tab.dart';
import 'package:komparo/UI/widgets/product_page/product_stores_tab.dart';
import 'package:komparo/UI/widgets/product_page/product_tab_bar.dart';
import 'package:komparo/UI/widgets/products/favorite_button.dart';

class ProductPage extends ConsumerStatefulWidget {
  final String productId;

  const ProductPage({super.key, required this.productId});

  @override
  ConsumerState<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends ConsumerState<ProductPage>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  final _targetPriceController = TextEditingController();
  final _targetPriceFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    _targetPriceController.dispose();
    _targetPriceFocus.dispose();
    super.dispose();
  }

  Future<void> _onBellPressed(Product product, Alert? alert) async {
    final userId = ref.read(userIdProvider)!;
    if (alert != null) {
      _targetPriceController.text = alert.targetPrice.toPriceText();
    }
    final targetPrice = await showModalBottomSheet<double>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => PriceAlertSheet(
        product: product,
        targetPriceController: _targetPriceController,
        targetPriceFocus: _targetPriceFocus,
      ),
    );
    if (targetPrice != null) {
      await DatabaseManager().setAlert(userId, product.id, targetPrice);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final product = ref.watch(productProvider(widget.productId));
    final alert = ref.watch(alertProvider(widget.productId));

    if (product == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Prodotto non più disponibile')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 52,
        centerTitle: true,
        leading: Center(
          child: IconButton(
            tooltip: 'Indietro',
            style: IconButton.styleFrom(backgroundColor: scheme.surfaceContainerHighest),
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          ),
        ),
        title: Text(
          product.title,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        actions: [
          FavoriteButton(productId: product.id),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(46),
          child: ProductTabBar(controller: _controller),
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: [
          ProductOverviewTab(product: product),
          ProductStoresTab(product: product),
          ProductPriceTrendTab(product: product),
          ProductSimilarTab(product: product),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: BestOfferBar(
          product: product,
          onPressed: product.bestOffer == null
              ? null
              : () => openLink(context, product.bestOffer!.url),
        ),
      ),
      floatingActionButton: alert == null
          ? FloatingActionButton(
              tooltip: 'Attiva avviso prezzo',
              shape: const CircleBorder(),
              backgroundColor: scheme.surfaceContainerLowest,
              onPressed: () => _onBellPressed(product, null),
              child: Icon(
                Icons.notifications_none,
                color: scheme.onSurfaceVariant,
              ),
            )
          : FloatingActionButton.extended(
              tooltip: 'Modifica avviso prezzo',
              backgroundColor: scheme.surfaceContainerLowest,
              foregroundColor: scheme.primary,
              onPressed: () => _onBellPressed(product, alert),
              icon: const Icon(Icons.notifications_active),
              label: Text(alert.targetPrice.toEuro()),
            ),
    );
  }
}
