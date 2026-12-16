import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/widgets/best_offer_bar.dart';
import 'package:komparo/UI/widgets/product_tabs/product_overview_tab.dart';
import 'package:komparo/UI/widgets/product_tabs/product_price_trend_tab.dart';
import 'package:komparo/UI/widgets/product_tabs/product_similar_tab.dart';
import 'package:komparo/UI/widgets/product_tabs/product_stores_tab.dart';

class ListingDetail extends StatefulWidget {
  final Product product;

  const ListingDetail({super.key, required this.product});

  @override
  State<ListingDetail> createState() => _ListingDetailState();
}

class _ListingDetailState extends State<ListingDetail>
    with SingleTickerProviderStateMixin {
  bool _favorite = false;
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
      height: 40,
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

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.title),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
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
                  borderRadius: BorderRadius.circular(11),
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
          IconButton(
            tooltip: _favorite ? 'Remove from favorites' : 'Add to favorites',
            isSelected: _favorite,
            onPressed: () => setState(() => _favorite = !_favorite),
            icon: const Icon(Icons.favorite_border),
            selectedIcon: const Icon(Icons.favorite),
          ),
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
        onPressed: () => _showDemo(context, 'Buy now (demo)'),
      ),
    );
  }
}

void _showDemo(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
