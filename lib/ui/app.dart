import 'package:flutter/material.dart';
import 'package:komparo/ui/pages/home_page.dart';
import 'package:komparo/ui/theme/komparo_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Komparo';
    return MaterialApp(
      title: appTitle,
      theme: KomparoTheme.light,
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

