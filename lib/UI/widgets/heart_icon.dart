import 'package:flutter/material.dart';

class HeartIcon extends StatelessWidget {
  final bool filled;
  final double size;

  const HeartIcon({super.key, required this.filled, this.size = 20});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        shape: BoxShape.circle,
        border: Border.all(color: scheme.outline, width: 1),
      ),
      child: Icon(
        filled ? Icons.favorite : Icons.favorite_border,
        size: size,
        color: filled ? scheme.error : scheme.onSurfaceVariant,
      ),
    );
  }
}
