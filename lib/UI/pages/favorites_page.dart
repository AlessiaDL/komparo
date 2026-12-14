import 'package:flutter/material.dart';
import 'package:komparo/UI/behaviors/app_localizations.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(AppLocalizations.of(context)!.translate('favorites')),
    );
  }
}
