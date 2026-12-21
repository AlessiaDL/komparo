import 'package:flutter/material.dart';
import 'package:komparo/UI/utils/price_format.dart';

class TargetPriceSlider extends StatelessWidget {
  final double value;
  final double max;
  final ValueChanged<double> onChanged;

  const TargetPriceSlider({
    super.key,
    required this.value,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Scegli il prezzo obiettivo',
            style: theme.textTheme.bodySmall,
          ),
          Slider(
            value: value,
            max: max,
            onChanged: onChanged,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(0.0.toEuro(), style: theme.textTheme.bodySmall),
              Text(max.toEuro(), style: theme.textTheme.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}
