enum ProductSort {
  relevance('Rilevanza'),
  cheapest('Meno caro'),
  discount('Sconto');

  final String displayName;
  const ProductSort(this.displayName);
}
