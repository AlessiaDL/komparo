import 'package:flutter/material.dart';

class ProductTabBar extends StatelessWidget {
  final TabController controller;

  const ProductTabBar({super.key, required this.controller});

  Widget _tab(IconData icon, String label) {
    return Tab(
      height: 34,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 18), const SizedBox(width: 6), Text(label)],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: TabBar(
          controller: controller,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          dividerColor: Colors.transparent,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            color: scheme.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          labelColor: scheme.primary,
          unselectedLabelColor: scheme.onSurfaceVariant,
          tabs: [
            _tab(Icons.inventory_2_outlined, 'Prodotto'),
            _tab(Icons.local_offer_outlined, 'Offerte'),
            _tab(Icons.show_chart, 'Andamento'),
            _tab(Icons.grid_view_outlined, 'Simili'),
          ],
        ),
      ),
    );
  }
}
