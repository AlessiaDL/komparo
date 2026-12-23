import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/app_bar_title.dart';
import 'package:komparo/UI/widgets/category_filter_bar.dart';
import 'package:komparo/UI/widgets/product_grid.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/enumerations/category.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/model/support/products_support.dart';

class AllProductsPage extends StatefulWidget {
  const AllProductsPage({super.key});

  @override
  State<AllProductsPage> createState() => _AllProductsPageState();
}

class _AllProductsPageState extends State<AllProductsPage> {
  late Stream<List<Product>> _productsStream;
  Category? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _productsStream = DatabaseManager().watchProducts();
  }

  void _selectCategory(Category? category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const AppBarTitle(icon: Icons.grid_view_rounded, title: 'Tutti i prodotti')),
      body: StreamBuilder<List<Product>>(
        stream: _productsStream,
        builder: (context, snapshot) {
          final products = snapshot.data ?? [];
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
        },
      ),
    );
  }
}
