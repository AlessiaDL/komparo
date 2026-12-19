import 'package:flutter/material.dart';

TextStyle? priceStyle(BuildContext context, Color color) {
  return Theme.of(context).textTheme.headlineMedium?.copyWith(
    fontWeight: FontWeight.bold,
    color: color,
  );
}

TextStyle? subtitleStyle(BuildContext context, Color color) {
  return Theme.of(context).textTheme.bodySmall?.copyWith(
    color: color.withValues(alpha: 0.6),
  );
}
