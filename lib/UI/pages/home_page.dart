import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/k_search_bar.dart';
import 'package:komparo/UI/widgets/fade_carousel.dart';
import 'package:komparo/model/managers/database_manager.dart';
import 'package:komparo/model/objects/product.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:LayoutBuilder(
  builder: (context, constraints) {
    return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
        Flexible(
        child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: constraints.maxWidth * 0.4,
          maxHeight: kToolbarHeight * 0.65,
        ),
          child: Image.asset('assets/images/logo.png',
              fit: BoxFit.contain),
        ),
        ),
            const SizedBox(width:8),
          const Flexible(
            child: Text(
              'Komparo',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          ],
        );

  },
        ),
      ),
      body: StreamBuilder<List<Product>>(
        stream: DatabaseManager().watchProducts(),
        builder: (context, snapshot) {
          final products = snapshot.data ?? [];
          return ListView(
            padding: const EdgeInsets.all(4),
            children: [
              KSearchBar(products: products),
              FadeCarousel(
                height: 400,
                viewportFraction: 0.85,
                products: products,
              ),
            ],
          );
        },
      ),
    );
  }
}