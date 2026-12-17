import 'package:flutter/material.dart';
import 'package:komparo/UI/pages/product_page.dart';
import 'package:komparo/UI/utils/price_format.dart';
import 'package:komparo/model/objects/product.dart';

class ProductWishlistCard extends StatefulWidget {
  final Product product;

  const ProductWishlistCard({super.key, required this.product});

  @override
  State<ProductWishlistCard> createState() => _ProductWishlistCardState();
}

class _ProductWishlistCardState extends State<ProductWishlistCard> {
  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    final placeholder = Container(
      color: Colors.primaries[product.id.hashCode % Colors.primaries.length]
          .withValues(alpha: 0.3),
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: product.imageUrl != null
                      ? Image.network(
                          product.imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              placeholder,
                        )
                      : placeholder,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.title,
                        style: TextStyle(fontSize: 16,fontWeight: FontWeight.w800)),
                    const SizedBox(width: 8),
                    Text(
                      product.bestPrice?.toEuro() ?? '—',
                      style: TextStyle(fontSize: 13),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: () => Navigator.of(this.context).push(
                        MaterialPageRoute(
                          builder: (context) => ProductPage(product: product),
                        ),
                      ),
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              'Vai all\'offerta',
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
