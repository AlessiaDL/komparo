import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/pages/product_page.dart';
import 'package:komparo/UI/pages/search_results_page.dart';
class KSearchBar extends StatefulWidget {
  final String hintText;
  final List<Product> products;
  const KSearchBar({
    super.key,
    this.hintText = 'Cerca prodotti, brand o negozi...',
    required this.products
  });
  @override
  State<KSearchBar> createState() => _KSearchBarState();
}

class _KSearchBarState extends State<KSearchBar> {
  final _searchController = SearchController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openResults(String query) {
    if (query.trim().isEmpty) return;
    _searchController.closeView(query);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SearchResultsPage(query: query, products: widget.products),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

  return Padding(
          padding: const .all(8.0),
          child: SearchAnchor(
            searchController: _searchController,
            viewOnSubmitted: _openResults,
            isFullScreen: false,
            shrinkWrap: true,
            viewConstraints: const BoxConstraints(maxHeight: 320),
            viewBuilder: (suggestions) => ListView(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              children: suggestions.toList(),
            ),
            builder: (BuildContext context, SearchController controller) {
              final ColorScheme scheme = Theme.of(context).colorScheme;
              return SearchBar(
                controller: controller,
                hintText: widget.hintText,
                hintStyle: WidgetStatePropertyAll<TextStyle>(
                  TextStyle(
                    color: scheme.onSurface.withValues(alpha: 0.45),
                    fontSize: 15,
                  ),
                ),
                elevation: const WidgetStatePropertyAll<double>(0),
                shadowColor: const WidgetStatePropertyAll<Color>(Colors.transparent),
                backgroundColor: WidgetStatePropertyAll<Color>(
                  scheme.surfaceContainerLowest,
                ),
                padding: const WidgetStatePropertyAll<EdgeInsets>(
                  EdgeInsets.symmetric(horizontal: 16.0),
                ),
                onTap: () {
                  controller.openView();
                },
                onChanged: (_) {
                  controller.openView();
                },
                leading: Icon(
                  Icons.search,
                  size: 18,
                  color: scheme.onSurface.withValues(alpha: 0.65),
                ),
              );
            },
            suggestionsBuilder:
                (BuildContext context, SearchController controller) {
                  final query = controller.text;
                  if(query.trim().isEmpty) return [];

                  final results = widget.products.where((p) => p.matches(query)).take(6);

                  if(results.isEmpty){
                    return [const ListTile(title: Text('Nessuna offerta trovata per questo prodotto'))];
                  }

                  return results.map((p)=> ListTile(title: Text(p.title),
                  subtitle: Text(p.brand),
                  trailing: p.bestPrice == null ? null : Text(p.bestPrice!.toEuro()),
                  onTap: () {
                    controller.closeView(p.title);
                    Navigator.of(this.context).push(
                      MaterialPageRoute(builder: (context) => ProductPage(productId: p.id)),
                    );
                  }));
            },
          ),
        );
  }
}