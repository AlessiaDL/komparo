import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/common/category_filter_bar.dart';
import 'package:komparo/UI/widgets/products/product_list_card.dart';
import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/enumerations/product_sort.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/support/products_support.dart';
import 'package:segmented_pill_control/segmented_pill_control.dart';

class SearchResultsPage extends StatefulWidget {
  final String query;
  final List<Product> products;

  const SearchResultsPage({super.key, required this.query, required this.products});

  @override
  State<SearchResultsPage> createState() => _SearchResultsPageState();
}

class _SearchResultsPageState extends State<SearchResultsPage> {
  final _searchController = TextEditingController();
  Category? _selectedCategory;
  ProductSort _sort = ProductSort.relevance;

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.query;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
    });
  }

  void _selectCategory(Category? category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _selectSort(ProductSort? sort) {
    if (sort == null) return;
    setState(() {
      _sort = sort;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final found = widget.products.where((p) => p.matches(_searchController.text)).toList();
    final filtered = ProductsSupport.filterByCategory(found, _selectedCategory);
    final results = ProductsSupport.sort(filtered, _sort);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: TextField(
            controller: _searchController,
            onChanged: (text) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Cerca prodotti o brand...',
              isDense: true,
              filled: true,
              fillColor: theme.colorScheme.surfaceContainerLowest,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              prefixIcon: const Icon(Icons.search, size: 20),
              suffixIcon: IconButton(
                tooltip: 'Cancella',
                icon: const Icon(Icons.close, size: 20),
                onPressed: _clearSearch,
              ),
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: Text(
              '${results.length} ${results.length == 1 ? 'risultato' : 'risultati'}',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          CategoryFilterBar(
            selectedCategory: _selectedCategory,
            onSelected: _selectCategory,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: SegmentedPillControl(
              initialIndex: _sort.index,
              onChanged: (index) => _selectSort(ProductSort.values[index]),
              theme: PillTheme(
                backgroundColor: theme.colorScheme.shadow.withValues(alpha: 0.12),
                selectedPillColor: theme.colorScheme.surfaceContainerLowest,
                selectedTextColor: theme.colorScheme.onSurface,
                unselectedTextColor: theme.colorScheme.onSurfaceVariant,
              ),
              segments: [
                for (final sort in ProductSort.values)
                  PillSegment(label: sort.displayName),
              ],
            ),
          ),
          for (final product in results) ProductListCard(product: product),
        ],
      ),
    );
  }
}
