import 'package:flutter/material.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/model/objects/product.dart';

class SearchResultsPage extends StatelessWidget {
  final String query;
  final List<Product> products;

  const SearchResultsPage({super.key, required this.query, required this.products});

  @override
  Widget build(BuildContext context) {
    final results = products.where((p) => p.matches(query)).toList();

    return Scaffold(
      appBar: AppBar(title: Text('Risultati per "$query"')),
      body: results.isEmpty
          ? const Center(child: Text('Nessun prodotto trovato'))
          : ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, index) {
                final product = results[index];
                final price = product.bestPrice;
                return ListTile(
                  title: Text(product.title),
                  subtitle: Text(product.brand),
                  trailing: price == null ? null : Text(price.toEuro()),
                );
              },
            ),
    );
  }
}
