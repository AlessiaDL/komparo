import 'package:flutter/material.dart';
class FadeCarousel extends StatefulWidget{
  final int itemCount;
  final double height;
  final double viewportFraction;

  const FadeCarousel({
    super.key,
    this.itemCount = 20,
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
        itemCount: widget.itemCount,
        itemBuilder: (context, index) {
          final double distance = (index - _currentPage).abs();
          final double opacity = (1.0 - (distance * 0.90)).clamp(0.15, 1.0);
          final double scale = (1.0 - (distance * 0.10)).clamp(0.95, 1.0);
          return Transform.scale(
            scale:scale,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: Opacity(
              opacity: opacity,
              child: Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Image.network(
                        'https://picsum.photos/500/?image=$index',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          );
        },
      ),
    );
  }
}
