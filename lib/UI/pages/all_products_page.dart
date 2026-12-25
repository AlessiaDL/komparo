import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/UI/widgets/common/app_bar_title.dart';
import 'package:komparo/UI/widgets/common/category_filter_bar.dart';
import 'package:komparo/UI/widgets/products/product_grid.dart';
import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/providers/products_provider.dart';
import 'package:komparo/model/support/products_support.dart';

class AllProductsPage extends ConsumerStatefulWidget {
  const AllProductsPage({super.key});

  @override
  ConsumerState<AllProductsPage> createState() => _AllProductsPageState();
}

class _AllProductsPageState extends ConsumerState<AllProductsPage> {
  Category? _selectedCategory;

  void _selectCategory(Category? category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final productsState = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(title: const AppBarTitle(icon: Icons.grid_view_rounded, title: 'Tutti i prodotti')),
      body: switch (productsState) {
        AsyncData(value: final products) => _buildContent(products),
        AsyncError() => const Center(child: Text('Impossibile caricare i prodotti')),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }

  Widget _buildContent(List<Product> products) {
    final filteredProducts = ProductsSupport.filterByCategory(products, _selectedCategory);

    return ListView(
      padding: const EdgeInsets.all(4),
      children: [
        CategoryFilterBar(
          selectedCategory: _selectedCategory,
          onSelected: _selectCategory,
        ),
        ProductGrid(products: filteredProducts),
      ],
    );
  }
}
