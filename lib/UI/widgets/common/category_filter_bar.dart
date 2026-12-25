import 'package:flutter/material.dart';
import 'package:komparo/model/objects/enumerations/category.dart';

class CategoryFilterBar extends StatelessWidget {
  final Category? selectedCategory;
  final ValueChanged<Category?> onSelected;

  const CategoryFilterBar({
    super.key,
    required this.selectedCategory,
    required this.onSelected,
  });

  IconData _categoryIcon(Category? category) {
    switch (category) {
      case null:
        return Icons.apps;
      case Category.smartphone:
        return Icons.smartphone;
      case Category.tablet:
        return Icons.tablet_mac;
      case Category.laptop:
        return Icons.laptop;
      case Category.desktop:
        return Icons.desktop_windows;
      case Category.monitor:
        return Icons.monitor;
      case Category.tv:
        return Icons.tv;
      case Category.audio:
        return Icons.headphones;
      case Category.wearable:
        return Icons.watch;
      case Category.camera:
        return Icons.photo_camera;
      case Category.gaming:
        return Icons.sports_esports;
      case Category.appliances:
        return Icons.kitchen;
      case Category.accessories:
        return Icons.cable;
    }
  }

  Widget _filterChip(BuildContext context, String label, Category? category) {
    final scheme = Theme.of(context).colorScheme;
    final isSelected = selectedCategory == category;
    final textColor = isSelected ? scheme.onSecondary : scheme.onSurface;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        avatar: Icon(_categoryIcon(category), size: 18, color: textColor),
        label: Text(label),
        showCheckmark: false,
        shape: const StadiumBorder(),
        side: BorderSide(color: scheme.outline),
        backgroundColor: scheme.surfaceContainerLowest,
        selectedColor: scheme.secondary,
        labelStyle: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
        selected: isSelected,
        onSelected: (selected) => onSelected(category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          _filterChip(context, 'Tutti', null),
          for (final category in Category.values)
            _filterChip(context, category.displayName, category),
        ],
      ),
    );
  }
}
