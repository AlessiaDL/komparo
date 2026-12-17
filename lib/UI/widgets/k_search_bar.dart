import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/UI/pages/product_page.dart';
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

  @override
  Widget build(BuildContext context) {

  return Padding(
          padding: const .all(8.0),
          child: SearchAnchor(
            isFullScreen: false,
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
                  scheme.surfaceContainerHighest.withValues(alpha: 0.35),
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
                      MaterialPageRoute(builder: (context) => ProductPage(product: p)),
                    );
                  }));
            },
          ),
        );
  }
}