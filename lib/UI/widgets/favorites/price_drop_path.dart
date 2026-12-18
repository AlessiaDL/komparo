import 'package:flutter/material.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/support/favorites_support.dart';

class PriceDropPath extends StatelessWidget {
  final Product product;
  final double targetPrice;

  const PriceDropPath({
    super.key,
    required this.product,
    required this.targetPrice,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final listPrice = product.effectiveRefPrice;
    final todayPrice = product.bestPrice;
    final todayDiscountAmount = FavoritesSupport.todayDiscountAmount(product);
    final todayDiscountPercent = FavoritesSupport.todayDiscountPercent(product);
    final missingAmount = FavoritesSupport.missingAmount(product, targetPrice);
    final missingPercent = FavoritesSupport.missingPercent(
      product,
      targetPrice,
    );
    final targetDiscountPercent = FavoritesSupport.targetDiscountPercent(
      product,
      targetPrice,
    );

    final bool hasListPrice = listPrice != null;

    final greyDot = Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: scheme.outline, shape: BoxShape.circle),
    );

    final todayDot = Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        shape: BoxShape.circle,
        border: Border.all(color: scheme.onSurface, width: 4),
      ),
    );

    final bell = Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: scheme.secondary,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.notifications_rounded,
        size: 16,
        color: scheme.onSecondary,
      ),
    );

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          if (hasListPrice)
            _buildPathRow(
              left: _buildMarker(
                marker: greyDot,
                lineColor: scheme.outline,
                showTopLine: false,
                showBottomLine: true,
              ),
              right: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Prezzo di listino',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Text(
                    listPrice.toEuro(),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ),
            ),
          if (hasListPrice)
            _buildPathRow(
              left: Column(
                children: [Expanded(child: _buildLine(true, scheme.outline))],
              ),
              right: const SizedBox(height: 10),
            ),
          _buildPathRow(
            left: _buildMarker(
              marker: todayDot,
              lineColor: scheme.outline,
              showTopLine: hasListPrice,
              showBottomLine: true,
            ),
            right: Row(
              children: [
                Expanded(
                  child: Text('Oggi costa', style: theme.textTheme.bodyMedium),
                ),
                Text(
                  todayPrice != null ? todayPrice.toEuro() : '—',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: scheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          _buildPathRow(
            left: Column(
              children: [
                Expanded(child: _buildLine(true, scheme.outline)),
                Icon(
                  Icons.keyboard_arrow_down,
                  size: 16,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
            right: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (todayDiscountPercent != null &&
                    todayDiscountAmount != null &&
                    todayDiscountAmount > 0)
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'sconto di oggi: −$todayDiscountPercent% (${todayDiscountAmount.toEuro()})',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                const SizedBox(height: 10),
                if (missingAmount != null && missingPercent != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: scheme.outline, width: 1),
                    ),
                    child: Text(
                      'deve calare ancora di ${missingAmount.toEuro()} ($missingPercent%)',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                const SizedBox(height: 10),
              ],
            ),
          ),
          _buildPathRow(
            left: _buildMarker(
              marker: bell,
              lineColor: scheme.outline,
              showTopLine: true,
              showBottomLine: false,
            ),
            right: Row(
              children: [
                Expanded(
                  child: Text(
                    'Ti avvisiamo a',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.secondary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    targetPrice.toEuro(),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: scheme.onSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (targetDiscountPercent != null)
            _buildPathRow(
              left: const SizedBox(),
              right: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'a quel prezzo lo sconto sarà −$targetDiscountPercent%',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPathRow({required Widget left, required Widget right}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(width: 28, child: left),
          const SizedBox(width: 10),
          Expanded(child: right),
        ],
      ),
    );
  }

  Widget _buildMarker({
    required Widget marker,
    required Color lineColor,
    required bool showTopLine,
    required bool showBottomLine,
  }) {
    return Column(
      children: [
        Expanded(child: _buildLine(showTopLine, lineColor)),
        marker,
        Expanded(child: _buildLine(showBottomLine, lineColor)),
      ],
    );
  }

  Widget _buildLine(bool visible, Color color) {
    if (!visible) {
      return const SizedBox();
    }
    return Container(width: 2, color: color);
  }
}
