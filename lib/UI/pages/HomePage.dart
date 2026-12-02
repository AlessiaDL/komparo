import 'package:flutter/material.dart';
import 'package:komparo/UI/widgets/KSearchBar.dart';
import 'package:komparo/UI/widgets/FadeCarousel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Komparo'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(4),
        children: const [
          KSearchBar(),
          FadeCarousel(
            height: 400,
            viewportFraction: 0.85,
            itemCount: 20,
          ),
        ],
      ),
    );
  }
}