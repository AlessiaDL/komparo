import 'package:flutter/material.dart';
class FadeScaleItem extends StatelessWidget {
  final double distance;
  final Widget child;

  const FadeScaleItem({
    super.key,
    required this.distance,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final double scale = (1.0 - (distance * 0.10)).clamp(0.95, 1.0);

    return Transform.scale(
      scale: scale,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: child,
      ),
    );
  }
}
