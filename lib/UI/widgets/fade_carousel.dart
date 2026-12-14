import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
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
  double _currentPage = 0.0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: widget.viewportFraction,
    );
    _pageController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_pageController.hasClients || _pageController.page == null) return;
    setState(() {
      _currentPage = _pageController.page!;
    });
  }

  @override
  void dispose() {
    _pageController.removeListener(_onScroll);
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
          return FadeScaleItem(
            distance: (index - _currentPage).abs(),
            child: ProductCard(product: widget.products[index]),
          );
        },
      ),
    );
  }
}
