import 'package:flutter/material.dart';

class FavoritesSummaryRow extends StatelessWidget {
  final int followedCount;
  final int belowTargetCount;

  const FavoritesSummaryRow({
    super.key,
    required this.followedCount,
    required this.belowTargetCount,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildCard(
              number: followedCount,
              label: 'seguiti',
              backgroundColor: scheme.surfaceContainerLowest,
              numberColor: scheme.onSurface,
              labelColor: scheme.onSurfaceVariant,
            ),
            _buildCard(
              number: belowTargetCount,
              label: 'sotto il tuo prezzo',
              backgroundColor: scheme.secondary,
              numberColor: scheme.onSecondary,
              labelColor: scheme.onSecondary,
            ),
            _buildCard(
              number: followedCount - belowTargetCount,
              label: 'in attesa',
              backgroundColor: scheme.inverseSurface,
              numberColor: scheme.secondary,
              labelColor: scheme.onInverseSurface,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({
    required int number,
    required String label,
    required Color backgroundColor,
    required Color numberColor,
    required Color labelColor,
  }) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        color: backgroundColor,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$number',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: numberColor,
                ),
              ),
              Text(
                label,
                style: TextStyle(fontSize: 12, height: 1.1, color: labelColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
