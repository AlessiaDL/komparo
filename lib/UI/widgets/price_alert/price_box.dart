import 'package:flutter/material.dart';

class PriceBox extends StatelessWidget {
  final String label;
  final Widget price;
  final Widget subtitle;
  final Color background;
  final Color textColor;
  final IconData? icon;

  const PriceBox({
    super.key,
    required this.label,
    required this.price,
    required this.subtitle,
    required this.background,
    required this.textColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: textColor,
                    ),
                  ),
                ),
                if (icon != null) Icon(icon, size: 18, color: textColor),
              ],
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(height: 40, child: price),
          SizedBox(
            height: 16,
            child: FittedBox(fit: BoxFit.scaleDown, child: subtitle),
          ),
        ],
      ),
    );
  }
}
