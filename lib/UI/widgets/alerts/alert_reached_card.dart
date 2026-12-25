import 'package:flutter/material.dart';
import 'package:komparo/UI/pages/product_page.dart';
import 'package:komparo/UI/utils/open_link.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/alerts/bell_icon.dart';
import 'package:komparo/UI/widgets/alerts/price_path_parts.dart';
import 'package:komparo/UI/widgets/common/store_logo.dart';
import 'package:komparo/UI/widgets/products/product_thumbnail.dart';
import 'package:komparo/model/objects/alert.dart';
import 'package:komparo/model/objects/product.dart';

class AlertReachedCard extends StatelessWidget {
  final Product product;
  final Alert alert;
  final VoidCallback? onRemove;

  const AlertReachedCard({
    super.key,
    required this.product,
    required this.alert,
    this.onRemove,
  });

  double get _todayPrice => product.bestPrice ?? 0;

  double get _belowTarget => alert.targetPrice - _todayPrice;

  String get _storeName => product.bestOffer?.store.displayName ?? '';

  void _openOffer(BuildContext context) {
    final url = product.bestOffer?.url ?? '';
    if (url.isNotEmpty) {
      openLink(context, url);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ProductPage(productId: product.id)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: scheme.primary, width: 2),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.primary.withValues(alpha: 0.35),
            scheme.secondary.withValues(alpha: 0.6),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(context),
          const SizedBox(height: 14),
          _buildPath(context),
          const SizedBox(height: 14),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
              backgroundColor: scheme.inverseSurface,
              foregroundColor: scheme.onInverseSurface,
            ),
            onPressed: () => _openOffer(context),
            iconAlignment: IconAlignment.end,
            icon: Icon(Icons.arrow_forward_rounded, color: scheme.secondary),
            label: Text('Compra ora su $_storeName'),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        _buildCheck(context, 48),
        const SizedBox(width: 12),
        Expanded(
          child: _buildTexts(
            context,
            'Ce l\'hai fatta!',
            '${product.title} ha superato il tuo obiettivo',
          ),
        ),
        IconButton(
          tooltip: 'Disattiva avviso',
          icon: const BellIcon(filled: true),
          onPressed: onRemove,
        ),
      ],
    );
  }

  Widget _buildProductRow(BuildContext context) {
    return Row(
      children: [
        ProductThumbnail(product: product, size: 52, radius: 14, iconSize: 26),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTexts(context, product.title, 'miglior prezzo da'),
              const SizedBox(height: 4),
              if (product.bestOffer != null)
                StoreLogo(store: product.bestOffer!.store),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTexts(BuildContext context, String title, String subtitle) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          subtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildCheck(BuildContext context, double size) {
    final scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: scheme.primary,
      child: Icon(Icons.check, size: size * 0.65, color: scheme.onPrimary),
    );
  }

  Widget _buildPath(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final greyStyle = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final greenStyle = theme.textTheme.bodySmall?.copyWith(
      color: scheme.primary,
      fontWeight: FontWeight.w600,
    );

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          _buildProductRow(context),
          const SizedBox(height: 14),
          if (product.hasDiscount)
            PricePathRow(
              left: PricePathMarker(
                marker: const PricePathDot(),
                lineColor: scheme.outline,
                showTopLine: false,
                showBottomLine: true,
              ),
              right: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Expanded(child: Text('Prezzo di listino', style: greyStyle)),
                    Text(
                      product.effectiveRefPrice!.toEuro(),
                      style: greyStyle?.copyWith(
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          PricePathRow(
            left: PricePathMarker(
              marker: const PricePathBell(),
              lineColor: scheme.primary,
              showTopLine: false,
              showBottomLine: true,
            ),
            right: Row(
              children: [
                Expanded(
                  child: Text(
                    'Il tuo obiettivo',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                Text(
                  alert.targetPrice.toEuro(),
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          PricePathRow(
            left: Column(
              children: [Expanded(child: PricePathLine(color: scheme.primary))],
            ),
            right: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                _belowTarget > 0
                    ? 'sceso ancora di ${_belowTarget.toEuro()}'
                    : 'obiettivo raggiunto',
                style: greenStyle,
              ),
            ),
          ),
          PricePathRow(
            left: PricePathMarker(
              marker: _buildCheck(context, 28),
              lineColor: scheme.primary,
              showTopLine: true,
              showBottomLine: false,
            ),
            right: Row(
              children: [
                Expanded(
                  child: Text(
                    'Oggi costa',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  _todayPrice.toEuro(),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: scheme.primary,
                  ),
                ),
              ],
            ),
          ),
          if (product.hasDiscount)
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'sconto ${product.discount}% sul listino',
                style: greenStyle,
              ),
            ),
        ],
      ),
    );
  }
}
