import 'package:flutter/material.dart';
import 'package:komparo/model/objects/product.dart';
import 'package:komparo/UI/pages/product_page.dart';
import 'package:komparo/UI/widgets/carousel/carousel_card.dart';
import 'package:komparo/UI/widgets/carousel/fade_scale_item.dart';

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
  var _currentPage = 0.0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: widget.viewportFraction,
    );
    _pageController.addListener(() => setState(() => _currentPage = _pageController.page ?? 0));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: _buildPageView(),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.products.length, (index) {
            final active = (index - _currentPage).abs() < 0.5;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: active ? 12 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: active
                    ? Theme.of(context).primaryColor
                    : Colors.grey.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildPageView() {
    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.horizontal,
      itemCount: widget.products.length,
      itemBuilder: (context, index) {
        return FadeScaleItem(
          distance: (index - _currentPage).abs(),
          child: GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProductPage(productId: widget.products[index].id)),
            ),
            child: CarouselCard(product: widget.products[index]),
          ),
        );
      },
    );
  }
}
