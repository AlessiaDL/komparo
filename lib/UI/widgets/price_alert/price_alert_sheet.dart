import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/price_point.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/providers/alerts_provider.dart';
import 'package:komparo/model/providers/auth_provider.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/price_alert/lowest_price_box.dart';
import 'package:komparo/UI/widgets/price_alert/percent_box.dart';
import 'package:komparo/UI/widgets/price_alert/price_alert_header.dart';
import 'package:komparo/UI/widgets/price_alert/save_alert_button.dart';
import 'package:komparo/UI/widgets/price_alert/target_price_box.dart';
import 'package:komparo/UI/widgets/price_alert/target_price_slider.dart';
import 'package:komparo/UI/widgets/price_alert/today_price_box.dart';

class PriceAlertSheet extends ConsumerStatefulWidget {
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
  ConsumerState<PriceAlertSheet> createState() => _PriceAlertSheetState();
}

class _PriceAlertSheetState extends ConsumerState<PriceAlertSheet> {
  late Stream<List<PricePoint>> _historyStream;
  @override
  void initState(){
    super.initState();
    _historyStream=DatabaseManager().watchPriceHistory(widget.product.id,30);
  }

  void _updatePrice() {
    setState(() {});
  }

  double _sliderValue() {
    final max = widget.product.bestPrice!;
    final targetPrice = widget.targetPriceController.text.toPrice();
    if (targetPrice == null || targetPrice > max) {
      return max;
    }
    return targetPrice;
  }

  void _onSliderChanged(double value) {
    widget.targetPriceController.text = value.toPriceText();
    _updatePrice();
  }

  void _activateAlert() {
    final targetPrice = widget.targetPriceController.text.toPrice();
    Navigator.pop(context, targetPrice);
  }

  Future<void> _deactivateAlert() async {
    final userId = ref.read(userIdProvider)!;
    await DatabaseManager().deleteAlert(userId, widget.product.id);
    if (mounted) {
      Navigator.pop(context);
    }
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
    final scheme = Theme.of(context).colorScheme;
    final alert = ref.watch(alertProvider(widget.product.id));

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: scheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            PriceAlertHeader(product: widget.product),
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
            const SizedBox(height: 12),
            if (widget.product.bestPrice != null)
              TargetPriceSlider(
                value: _sliderValue(),
                max: widget.product.bestPrice!,
                onChanged: _onSliderChanged,
              ),
            const SizedBox(height: 12),
            LowestPriceBox(historyStream: _historyStream),
            const SizedBox(height: 24),
            SaveAlertButton(onPressed: _activateAlert),
            if (alert != null)
              TextButton(
                onPressed: _deactivateAlert,
                child: const Text('Disattiva avviso'),
              ),
          ],
        ),
      ),
    );
  }
}
