import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/model/objects/price_point.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/providers/price_history_provider.dart';

enum _Range {
  week('7 giorni', 7),
  month('30 giorni', 30),
  quarter('90 giorni', 90);

  const _Range(this.label, this.days);
  final String label;
  final int days;
}

const _months = [
  'gen', 'feb', 'mar', 'apr', 'mag', 'giu',
  'lug', 'ago', 'set', 'ott', 'nov', 'dic',
];

String _dateLabel(DateTime d) => '${d.day} ${_months[d.month - 1]}';

String _axisMoney(double v) =>
    v >= 1000 ? '€${(v / 1000).toStringAsFixed(v % 1000 == 0 ? 0 : 1)}K' : '€${v.round()}';

/// Rounds the top of the axis up to the next value that divides into 4 clean ticks.
double _niceMax(double value) {
  final magnitude = math.pow(10, (math.log(value) / math.ln10).floor());
  for (final step in const [1.0, 1.2, 1.6, 2.0, 2.4, 3.0, 4.0, 6.0, 8.0, 10.0]) {
    if (step * magnitude >= value) return step * magnitude;
  }
  return value;
}

class ProductPriceTrendTab extends ConsumerStatefulWidget {
  final Product product;

  const ProductPriceTrendTab({super.key, required this.product});

  @override
  ConsumerState<ProductPriceTrendTab> createState() => _ProductPriceTrendTabState();
}

class _ProductPriceTrendTabState extends ConsumerState<ProductPriceTrendTab> {
  var _range = _Range.month;
  int? _hover;


  void _updateHover(double dx, double width, int count) {
    final plot = width - _LinePainter.left - _LinePainter.right;
    final t = ((dx - _LinePainter.left) / plot).clamp(0.0, 1.0);
    final index = (t * (count - 1)).round();
    if (index != _hover) setState(() => _hover = index);
  }

  @override
  Widget build(BuildContext context) {
    final historyState = ref.watch(priceHistoryProvider(widget.product.id, _range.days));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SegmentedButton<_Range>(
          showSelectedIcon: false,
          segments: [
            for (final r in _Range.values)
              ButtonSegment(value: r, label: Text(r.label)),
          ],
          selected: {_range},
          onSelectionChanged: (s) => setState(() {
            _range = s.first;
            _hover = null;
          }),
        ),
        const SizedBox(height: 16),
        switch (historyState) {
          AsyncData(value: final history) => _buildContent(history),
          AsyncError() => const Center(child: Text('Impossibile caricare lo storico')),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ],
    );
  }

  Widget _buildContent(List<PricePoint> history) {
    if (history.length < 2) {
      return const Center(child: Text('Non ci sono ancora abbastanza dati'));
    }
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final prices = [for (final point in history) point.price];
    final average = prices.reduce((a, b) => a + b) / prices.length;
    final change = (prices.last - prices.first) / prices.first * 100;
    final maxY = _niceMax(prices.reduce(math.max));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          Text(
            prices.last.toEuro(),
            style: theme.textTheme.headlineMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          Text(
            '${change >= 0 ? '+' : ''}${change.toStringAsFixed(1)}% negli ultimi ${_range.days} giorni',
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 280,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                return MouseRegion(
                  onHover: (e) => _updateHover(e.localPosition.dx, width,history.length),
                  onExit: (_) => setState(() => _hover = null),
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: (d) => _updateHover(d.localPosition.dx, width,history.length),
                    onHorizontalDragStart: (d) =>
                        _updateHover(d.localPosition.dx, width,history.length),
                    onHorizontalDragUpdate: (d) =>
                        _updateHover(d.localPosition.dx, width,history.length),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fill(
                          child: Semantics(
                            label:
                            'Andamento del prezzo negli ultimi ${_range.days} giorni',
                            child: TweenAnimationBuilder<double>(
                              key: ValueKey(_range),
                              tween: Tween(begin: 0, end: 1),
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeOutCubic,
                              builder: (context, reveal, _) => CustomPaint(
                                painter: _LinePainter(
                                  prices: prices,
                                  maxY: maxY,
                                  hover: _hover,
                                  reveal: reveal,
                                  firstLabel: _dateLabel(history.first.date),
                                  middleLabel: _dateLabel(history[history.length ~/ 2].date),
                                  lastLabel: _dateLabel(history.last.date),
                                  scheme: scheme,
                                  labelStyle: theme.textTheme.labelSmall!
                                      .copyWith(
                                      color: scheme.onSurfaceVariant),
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (_hover != null)
                          _Tooltip(
                            x: _LinePainter.xFor(_hover!, history.length, width),
                            chartWidth: width,
                            date: _dateLabel(history[_hover!].date),
                            price: prices[_hover!],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _Figure(
                label: 'Prezzo medio',
                value: average.toEuro(),
              ),
              _Figure(
                label: 'Prezzo minimo',
                value: prices.reduce(math.min).toEuro(),
              ),
            ],
          ),
      ],
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          Text(value, style: theme.textTheme.titleMedium),
        ],
      ),
    );
  }
}

class _Tooltip extends StatelessWidget {
  const _Tooltip({
    required this.x,
    required this.chartWidth,
    required this.date,
    required this.price,
  });

  static const _width = 136.0;

  final double x;
  final double chartWidth;
  final String date;
  final double price;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // Sit beside the crosshair, flipping sides so the card never leaves the plot.
    final left = x + 12 + _width > chartWidth ? x - 12 - _width : x + 12;

    return Positioned(
      left: left.clamp(0.0, math.max(0.0, chartWidth - _width)),
      top: 4,
      width: _width,
      child: IgnorePointer(
        child: Material(
          elevation: 3,
          color: scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(date, style: theme.textTheme.labelMedium),
                Text(price.toEuro(), style: theme.textTheme.titleSmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LinePainter extends CustomPainter {
  _LinePainter({
    required this.prices,
    required this.maxY,
    required this.hover,
    required this.reveal,
    required this.firstLabel,
    required this.middleLabel,
    required this.lastLabel,
    required this.scheme,
    required this.labelStyle,
  });

  static const left = 40.0;
  static const right = 10.0;
  static const top = 8.0;
  static const bottom = 24.0;
  static const _ticks = 4;

  final List<double> prices;
  final double maxY;
  final int? hover;
  final double reveal;
  final String firstLabel;
  final String middleLabel;
  final String lastLabel;
  final ColorScheme scheme;
  final TextStyle labelStyle;

  static double xFor(int index, int count, double width) =>
      left + (width - left - right) * index / (count - 1);

  double _yFor(double value, double height) {
    final plot = height - top - bottom;
    return top + plot * (1 - value / maxY);
  }

  void _text(Canvas canvas, String text, Offset at, {double alignX = 0}) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: labelStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, at - Offset(painter.width * alignX, painter.height / 2));
  }

  Path _path(List<double> values, Size size) {
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = xFor(i, values.length, size.width);
      final y = _yFor(values[i], size.height);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = scheme.outlineVariant.withValues(alpha: 0.6)
      ..strokeWidth = 1;

    for (var i = 0; i <= _ticks; i++) {
      final value = maxY / _ticks * i;
      final y = _yFor(value, size.height);
      canvas.drawLine(Offset(left, y), Offset(size.width - right, y), grid);
      _text(canvas, _axisMoney(value), Offset(left - 6, y), alignX: 1);
    }

    final labelY = size.height - bottom / 2 + 2;
    _text(canvas, firstLabel, Offset(left, labelY));
    _text(canvas, middleLabel, Offset((left + size.width - right) / 2, labelY),
        alignX: 0.5);
    _text(canvas, lastLabel, Offset(size.width - right, labelY), alignX: 1);

    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width * reveal, size.height));

    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;


    final currentPath = _path(prices, size);
    final baseline = _yFor(0, size.height);
    final area = Path.from(currentPath)
      ..lineTo(size.width - right, baseline)
      ..lineTo(left, baseline)
      ..close();
    canvas.drawPath(
      area,
      Paint()..color = scheme.primary.withValues(alpha: 0.1),
    );
    canvas.drawPath(currentPath, line..color = scheme.primary);
    canvas.restore();

    final index = hover;
    if (index == null) return;

    final x = xFor(index, prices.length, size.width);
    canvas.drawLine(
      Offset(x, top),
      Offset(x, baseline),
      Paint()
        ..color = scheme.outline
        ..strokeWidth = 1,
    );
    _dot(canvas, Offset(x, _yFor(prices[index], size.height)), scheme.primary);
  }

  void _dot(Canvas canvas, Offset at, Color color) {
    canvas.drawCircle(at, 6, Paint()..color = scheme.surface);
    canvas.drawCircle(at, 4, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_LinePainter old) =>
      old.prices != prices ||
          old.hover != hover ||
          old.reveal != reveal ||
          old.scheme != scheme;
}
