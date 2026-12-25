import 'package:flutter/material.dart';

class PricePathRow extends StatelessWidget {
  final Widget left;
  final Widget right;
  final double leftWidth;

  const PricePathRow({
    super.key,
    required this.left,
    required this.right,
    this.leftWidth = 28,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(width: leftWidth, child: left),
          const SizedBox(width: 10),
          Expanded(child: right),
        ],
      ),
    );
  }
}

class PricePathLine extends StatelessWidget {
  final Color color;

  const PricePathLine({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(width: 2, color: color);
  }
}

class PricePathMarker extends StatelessWidget {
  final Widget marker;
  final Color lineColor;
  final bool showTopLine;
  final bool showBottomLine;

  const PricePathMarker({
    super.key,
    required this.marker,
    required this.lineColor,
    required this.showTopLine,
    required this.showBottomLine,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: showTopLine
              ? PricePathLine(color: lineColor)
              : const SizedBox(),
        ),
        marker,
        Expanded(
          child: showBottomLine
              ? PricePathLine(color: lineColor)
              : const SizedBox(),
        ),
      ],
    );
  }
}

class PricePathDot extends StatelessWidget {
  const PricePathDot({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: scheme.outline, shape: BoxShape.circle),
    );
  }
}

class PricePathBell extends StatelessWidget {
  const PricePathBell({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: scheme.secondary,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.notifications_rounded,
        size: 16,
        color: scheme.onSecondary,
      ),
    );
  }
}
