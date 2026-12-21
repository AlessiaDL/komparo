extension PriceFormat on double {
  String toEuro() => '€ ${toStringAsFixed(2).replaceAll('.', ',')}';

  String toPriceText() => toStringAsFixed(2).replaceAll('.', ',');
}

extension PriceParse on String {
  double? toPrice() => double.tryParse(replaceAll(',', '.'));
}
