import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/price_alert/price_box.dart';
import 'package:komparo/UI/widgets/price_alert/price_box_styles.dart';

class TodayPriceBox extends StatelessWidget {
  final Product product;

  const TodayPriceBox({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final listPrice = product.effectiveRefPrice;
    return PriceBox(
      label: 'Prezzo di oggi',
      price: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          product.bestPrice?.toEuro() ?? '—',
          style: priceStyle(context, scheme.onSurface),
        ),
      ),
      subtitle: Row(
        children: [
          Text('Listino: ', style: subtitleStyle(context, scheme.onSurface)),
          Text(
            listPrice?.toEuro() ?? '—',
            style: subtitleStyle(context, scheme.onSurface)?.copyWith(
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ],
      ),
      background: scheme.surface,
      textColor: scheme.onSurface,
    );
  }
}
