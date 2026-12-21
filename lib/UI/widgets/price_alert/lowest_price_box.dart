import 'package:flutter/material.dart';
import 'package:komparo/model/objects/price_point.dart';
import 'package:komparo/model/support/favorites_support.dart';
import 'package:komparo/UI/utils/price_format.dart';

class LowestPriceBox extends StatelessWidget {
  final Stream<List<PricePoint>> historyStream;

  const LowestPriceBox({super.key, required this.historyStream});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return StreamBuilder<List<PricePoint>>(
      stream: historyStream,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox.shrink();
        }
        final minimum = FavoritesSupport.minimumPriceLastNDays(snapshot.data!);
        if (minimum == null) {
          return const SizedBox.shrink();
        }
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Icon(Icons.history, color: scheme.onSurfaceVariant),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Prezzo più basso degli ultimi 30 giorni: ${minimum.toEuro()}',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
