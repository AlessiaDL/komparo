extension PriceFormat on double {
  String toEuro() => '€ ${toStringAsFixed(2).replaceAll('.', ',')}';
}
