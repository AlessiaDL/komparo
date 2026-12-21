import 'package:flutter/material.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/favorite.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/utils/open_link.dart';
import 'package:komparo/UI/widgets/best_offer_bar.dart';
import 'package:komparo/UI/widgets/price_alert/price_alert_sheet.dart';
import 'package:komparo/UI/widgets/product_tabs/product_overview_tab.dart';
import 'package:komparo/UI/widgets/product_tabs/product_price_trend_tab.dart';
import 'package:komparo/UI/widgets/product_tabs/product_similar_tab.dart';
import 'package:komparo/UI/widgets/product_tabs/product_stores_tab.dart';
import 'package:komparo/UI/widgets/product_tabs/product_tab_bar.dart';

class ProductPage extends StatefulWidget {
  final Product product;

  const ProductPage({super.key, required this.product});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage>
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

  void _showDraggableSheet(BuildContext context, bool isFavorite) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => PriceAlertSheet(
        product: widget.product,
        isFavorite: isFavorite,
        targetPriceController: _targetPriceController,
        targetPriceFocus: _targetPriceFocus,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final userId = AuthenticationManager().currentUser!.uid;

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
          widget.product.title,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(46),
          child: ProductTabBar(controller: _controller),
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: [
          ProductOverviewTab(product: widget.product),
          ProductStoresTab(product: widget.product),
          ProductPriceTrendTab(product: widget.product),
          ProductSimilarTab(product: widget.product),
        ],
      ),
      bottomNavigationBar: BestOfferBar(
        product: widget.product,
        onPressed: widget.product.bestOffer == null
            ? null
            : () => openLink(context, widget.product.bestOffer!.url),
      ),
      floatingActionButton: StreamBuilder<List<Favorite>>(
        stream: DatabaseManager().watchFavorites(userId),
        builder: (context, snapshot) {
          final favorites = snapshot.data ?? [];
          final isFavorite = favorites.any((f) => f.productId == widget.product.id);
          return FloatingActionButton(
            tooltip: isFavorite ? 'Modifica avviso prezzo' : 'Aggiungi ai preferiti',
            shape: const CircleBorder(),
            backgroundColor: scheme.surfaceContainerLowest,
            onPressed: () => _showDraggableSheet(context, isFavorite),
            child: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? scheme.error : scheme.onSurfaceVariant,
            ),
          );
        },
      ),
    );
  }
}
