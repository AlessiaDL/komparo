import 'package:flutter/material.dart';
import 'package:komparo/UI/aspects/komparo_theme.dart';

class DiscountBadge extends StatelessWidget {
  final int discount;
  final Color color;

  const DiscountBadge({
    super.key,
    required this.discount,
    this.color = KomparoTheme.green,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: color.withAlpha(110),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        '-$discount%',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w800,
          height: 1.2,
          fontFeatures: [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
