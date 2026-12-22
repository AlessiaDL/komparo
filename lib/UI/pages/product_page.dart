import 'package:flutter/material.dart';
import 'package:komparo/model/managers/authentication_manager.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/price_alert.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/utils/open_link.dart';
import 'package:komparo/UI/utils/price_format.dart';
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
  late String _userId;
  late Stream<bool> _isFavoriteStream;
  late Stream<PriceAlert?> _alertStream;

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 4, vsync: this);
    _userId = AuthenticationManager().currentUser!.uid;
    _isFavoriteStream = DatabaseManager().watchIsFavorite(_userId, widget.product.id);
    _alertStream = DatabaseManager().watchAlert(_userId, widget.product.id);
  }

  @override
  void dispose() {
    _controller.dispose();
    _targetPriceController.dispose();
    _targetPriceFocus.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _onHeartPressed(bool isFavorite) async {
    await DatabaseManager().toggleFavorite(_userId, widget.product.id, isFavorite);
    if (!mounted) {
      return;
    }
    if (isFavorite) {
      _showMessage('Rimosso dai preferiti');
    } else {
      _showMessage('Aggiunto ai preferiti');
    }
  }

  Future<void> _onBellPressed(PriceAlert? alert) async {
    if (alert != null) {
      _targetPriceController.text = alert.targetPrice.toPriceText();
    }
    final targetPrice = await showModalBottomSheet<double>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => PriceAlertSheet(
        product: widget.product,
        hasAlert: alert != null,
        targetPriceController: _targetPriceController,
        targetPriceFocus: _targetPriceFocus,
      ),
    );
    if (targetPrice != null) {
      await DatabaseManager().setAlert(_userId, widget.product.id, targetPrice);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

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
        actions: [
          StreamBuilder<bool>(
            stream: _isFavoriteStream,
            builder: (context, snapshot) {
              final isFavorite = snapshot.data ?? false;
              return IconButton(
                tooltip: isFavorite ? 'Rimuovi dai preferiti' : 'Aggiungi ai preferiti',
                style: IconButton.styleFrom(backgroundColor: scheme.surfaceContainerHighest),
                onPressed: () => _onHeartPressed(isFavorite),
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? scheme.error : scheme.onSurfaceVariant,
                ),
              );
            },
          ),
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
      floatingActionButton: StreamBuilder<PriceAlert?>(
        stream: _alertStream,
        builder: (context, snapshot) {
          final alert = snapshot.data;
          if (alert == null) {
            return FloatingActionButton(
              tooltip: 'Attiva avviso prezzo',
              shape: const CircleBorder(),
              backgroundColor: scheme.surfaceContainerLowest,
              onPressed: () => _onBellPressed(null),
              child: Icon(
                Icons.notifications_none,
                color: scheme.onSurfaceVariant,
              ),
            );
          }
          return FloatingActionButton.extended(
            tooltip: 'Modifica avviso prezzo',
            backgroundColor: scheme.surfaceContainerLowest,
            foregroundColor: scheme.primary,
            onPressed: () => _onBellPressed(alert),
            icon: const Icon(Icons.notifications_active),
            label: Text(alert.targetPrice.toEuro()),
          );
        },
      ),
    );
  }
}
