import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:komparo/UI/theme/komparo_theme.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/widgets/discount_badge.dart';
import 'package:komparo/model/objects/offer.dart';
import 'package:komparo/model/objects/product.dart';

class StoreCard extends StatelessWidget {
  final Offer offer;
  final Product product;
  final double? refPrice;

  const StoreCard({super.key, required this.offer, this.refPrice, required this.product});

  double? get _saving {
    final ref = refPrice;
    if (ref == null || ref <= offer.price) return null;
    return ref - offer.price;
  }

  int? get _discount {
    final saving = _saving;
    if (saving == null) return null;
    final percent = (saving / refPrice! * 100).round();
    return percent > 0 ? percent : null;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final store = offer.store;
    final saving = _saving;
    final discount = _discount;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: 120,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(
              color: Colors.white,
              child: Image.asset(
                store.imageAsset,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.storefront_outlined,
                  size: 80,
                  color: scheme.onSecondaryContainer,
                ),
              ),
            ),
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Align(
                alignment: Alignment.bottomLeft,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(14, 6, 8, 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(90),
                        border: Border.all(
                          color: Colors.black.withValues(alpha: 0.08),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              store.displayName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF1C1B1F),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              offer.price.toEuro(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF1C1B1F),
                                fontWeight: FontWeight.w800,
                                fontFeatures: [FontFeature.tabularFigures()],
                              ),
                            ),
                          ),
                          if (saving != null) ...[
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                'Salvi ${saving.toEuro()}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: KomparoTheme.green,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(width: 2),
                          const Icon(
                            Icons.chevron_right,
                            size: 20,
                            color: Color(0xFF1C1B1F),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (discount != null)
              Positioned(
                top: 10,
                right: 10,
                child: DiscountBadge(discount: discount),
              ),
            if (offer == product.bestOffer)
              Positioned(
                top: 10,
                left: 10,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(10, 5, 12, 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(
                          color: Colors.black.withValues(alpha: 0.08),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: 16,
                            color: KomparoTheme.green,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Offerta migliore',
                            style: TextStyle(
                              color: Color(0xFF1C1B1F),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: () => _showDemo(context, store.displayName),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _showDemo(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
