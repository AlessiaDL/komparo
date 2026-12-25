import 'package:flutter/material.dart';
import 'package:komparo/model/objects/enumerations/store.dart';

class StoreLogo extends StatelessWidget {
  final Store store;
  final double size;
  final String? label;
  final Color? textColor;

  const StoreLogo({
    super.key,
    required this.store,
    this.size = 24,
    this.label,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Container(
            width: size,
            height: size,
            color: Colors.white,
            child: Image.asset(
              store.imageAsset,
              fit: BoxFit.cover,
              cacheWidth: 400,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.storefront_rounded,
                size: size * 0.7,
                color: Colors.black54,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label ?? store.displayName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: textColor ?? theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
