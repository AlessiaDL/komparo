import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';

class ImageContainer extends StatelessWidget{
  final Product product;
  const ImageContainer({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Container(
        height: 260,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: scheme.shadow.withValues(alpha: 0.26),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: scheme.outline, width: 2.5),
        ),
        child: SizedBox.expand(
          child: product.imageUrl != null
              ? Image.network(product.imageUrl!, fit: BoxFit.cover)
              : Container(
            color: scheme.secondaryContainer,
            child: Icon(
              Icons.image_not_supported_outlined,
              size: 64,
              color: scheme.onSecondaryContainer,
            ),
          ),
        ),
      ),
    );
  }
}
