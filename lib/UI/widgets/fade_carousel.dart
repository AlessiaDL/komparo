import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/pages/product_page.dart';
import 'package:komparo/UI/widgets/fade_scale_item.dart';
import 'package:komparo/UI/widgets/product_card.dart';

class FadeCarousel extends StatefulWidget{
  final List<Product> products;
  final double height;
  final double viewportFraction;

  const FadeCarousel({
    super.key,
    required this.products,
    this.height = 400,
    this.viewportFraction = 0.85,
  });
  @override
  State<FadeCarousel> createState() {
    return _FadePageCarouselState();
  }
}

class _FadePageCarouselState extends State<FadeCarousel> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: widget.viewportFraction,
    );
  }

  double get _currentPage {
    if (!_pageController.hasClients || !_pageController.position.haveDimensions) {
      return _pageController.initialPage.toDouble();
    }
    return _pageController.page ?? _pageController.initialPage.toDouble();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: widget.products.length,
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: _pageController,
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ListingDetail(product: widget.products[index])),
              ),
              child: ProductCard(product: widget.products[index]),
            ),
            builder: (context, child) {
              return FadeScaleItem(
                distance: (index - _currentPage).abs(),
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}
