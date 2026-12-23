import 'package:flutter/material.dart';
import 'package:komparo/UI/behaviors/app_localizations.dart';
import 'package:komparo/UI/pages/alerts_page.dart';
import 'package:komparo/UI/pages/favorites_page.dart';
import 'package:komparo/UI/pages/home_page.dart';
import 'package:komparo/UI/pages/profile_page.dart';

class Layout extends StatelessWidget {
  const Layout({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        body: const TabBarView(
          children: [
            HomePage(),
            FavoritesPage(),
            AlertsPage(),
            ProfilePage(),
          ],
        ),
        bottomNavigationBar: Material(
          color: Theme.of(context).colorScheme.surfaceContainerLowest,
          elevation: 8,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: SafeArea(
            top: false,
            child: TabBar(
              dividerColor: Colors.transparent,
              indicatorColor: Colors.transparent,
              splashBorderRadius: BorderRadius.circular(40),
              tabs: [
                Tab(text: localizations.translate('home'), icon: const Icon(Icons.home_rounded)),
                Tab(text: localizations.translate('favorites'), icon: const Icon(Icons.favorite_rounded)),
                const Tab(text: 'Avvisi', icon: Icon(Icons.notifications_rounded)),
                Tab(text: localizations.translate('profile'), icon: const Icon(Icons.person_rounded)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
