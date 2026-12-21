import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/support/favorites_support.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/price_alert/price_box.dart';
import 'package:komparo/UI/widgets/price_alert/price_box_styles.dart';

class TargetPriceBox extends StatelessWidget {
  final Product product;
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onChanged;

  const TargetPriceBox({
    super.key,
    required this.product,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  String _percentLabel() {
    final targetPrice = controller.text.toPrice();
    if (targetPrice == null) return '';
    final percent = FavoritesSupport.missingPercent(product, targetPrice);
    if (percent == null) return '';
    if (percent > 0) return '−$percent% da oggi';
    return 'Già raggiunto';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () => focusNode.requestFocus(),
      child: PriceBox(
        label: 'Avvisami sotto',
        icon: Icons.notifications_active_outlined,
        price: TextField(
          controller: controller,
          focusNode: focusNode,
          onChanged: (text) => onChanged(),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d{0,2}')),
          ],
          style: priceStyle(context, scheme.onSecondary),
          cursorColor: scheme.onSecondary,
          decoration: InputDecoration(
            isCollapsed: true,
            border: InputBorder.none,
            floatingLabelBehavior: FloatingLabelBehavior.always,
            prefixText: '€ ',
            prefixStyle: priceStyle(context, scheme.onSecondary),
            hintText: '0,00',
            hintStyle: priceStyle(context, scheme.onSecondary.withValues(alpha: 0.4)),
          ),
        ),
        subtitle: Text(
          _percentLabel(),
          style: subtitleStyle(context, scheme.onSecondary),
        ),
        background: scheme.secondary,
        textColor: scheme.onSecondary,
      ),
    );
  }
}
