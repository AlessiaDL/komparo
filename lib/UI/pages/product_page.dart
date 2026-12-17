import 'package:flutter/material.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/favorite.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/utils/open_link.dart';
import 'package:komparo/UI/widgets/best_offer_bar.dart';
import 'package:komparo/UI/widgets/product_tabs/product_overview_tab.dart';
import 'package:komparo/UI/widgets/product_tabs/product_price_trend_tab.dart';
import 'package:komparo/UI/widgets/product_tabs/product_similar_tab.dart';
import 'package:komparo/UI/widgets/product_tabs/product_stores_tab.dart';

class ProductPage extends StatefulWidget {
  final Product product;

  const ProductPage({super.key, required this.product});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _tab(IconData icon, String label) {
    return Tab(
      height: 34,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 18), const SizedBox(width: 6), Text(label)],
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
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: TabBar(
                controller: _controller,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: Colors.transparent,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                labelColor: scheme.primary,
                unselectedLabelColor: scheme.onSurfaceVariant,
                tabs: [
                  _tab(Icons.inventory_2_outlined, 'Prodotto'),
                  _tab(Icons.local_offer_outlined, 'Offerte'),
                  _tab(Icons.show_chart, 'Andamento'),
                  _tab(Icons.grid_view_outlined, 'Simili'),
                ],
              ),
            ),
          ),
        ),
        actions: [
          StreamBuilder<List<Favorite>>(
            stream: DatabaseManager().watchFavorites(userId),
            builder: (context, snapshot) {
              final favorites = snapshot.data ?? [];
              final isFavorite = favorites.any((f) => f.productId == widget.product.id);
              return IconButton(
                tooltip: isFavorite ? 'Rimuovi dai preferiti' : 'Aggiungi ai preferiti',
                style: IconButton.styleFrom(backgroundColor: scheme.surfaceContainerHighest),
                isSelected: isFavorite,
                onPressed: () => DatabaseManager().toggleFavorite(userId, widget.product.id, isFavorite),
                icon: const Icon(Icons.favorite_border, size: 20),
                selectedIcon: const Icon(Icons.favorite, size: 20, color: Colors.red),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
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
      bottomSheet: BestOfferBar(
        product: widget.product,
        onPressed: widget.product.bestOffer == null
            ? null
            : () => openLink(context, widget.product.bestOffer!.url),
      ),
    );
  }
}
