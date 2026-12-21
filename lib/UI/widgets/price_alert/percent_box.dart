import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/price_alert/price_box_styles.dart';

class PercentBox extends StatelessWidget {
  final int percent;
  final Product product;
  final TextEditingController controller;
  final VoidCallback onChanged;

  const PercentBox({
    super.key,
    required this.percent,
    required this.product,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final todayPrice = product.bestPrice;
    if (todayPrice == null) return const SizedBox();
    final discount = todayPrice * percent / 100;
    final newPrice = todayPrice - discount;
    final newPriceText = newPrice.toPriceText();
    final isSelected = controller.text == newPriceText;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        controller.text = newPriceText;
        onChanged();
      },
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? scheme.secondary.withValues(alpha: 0.35)
              : scheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: isSelected ? scheme.secondary : scheme.outline,
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Text(
              '−$percent%',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: scheme.onSurface,
              ),
            ),
            Text(
              '−${discount.toEuro()}',
              style: subtitleStyle(context, scheme.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}
