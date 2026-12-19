import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/widgets/price_alert/percent_box.dart';
import 'package:komparo/UI/widgets/price_alert/target_price_box.dart';
import 'package:komparo/UI/widgets/price_alert/today_price_box.dart';

class PriceAlertSheet extends StatefulWidget {
  final Product product;
  final TextEditingController targetPriceController;
  final FocusNode targetPriceFocus;

  const PriceAlertSheet({
    super.key,
    required this.product,
    required this.targetPriceController,
    required this.targetPriceFocus,
  });

  @override
  State<PriceAlertSheet> createState() => _PriceAlertSheetState();
}

class _PriceAlertSheetState extends State<PriceAlertSheet> {
  void _updatePrice() {
    setState(() {});
  }

  Widget _percentBox(int percent) {
    return PercentBox(
      percent: percent,
      product: widget.product,
      controller: widget.targetPriceController,
      onChanged: _updatePrice,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.25,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => ListView(
          controller: scrollController,
          padding: const EdgeInsets.all(24),
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(
              widget.product.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: TodayPriceBox(product: widget.product)),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(Icons.arrow_forward),
                ),
                Expanded(
                  child: TargetPriceBox(
                    product: widget.product,
                    controller: widget.targetPriceController,
                    focusNode: widget.targetPriceFocus,
                    onChanged: _updatePrice,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _percentBox(5)),
                const SizedBox(width: 8),
                Expanded(child: _percentBox(10)),
                const SizedBox(width: 8),
                Expanded(child: _percentBox(20)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
