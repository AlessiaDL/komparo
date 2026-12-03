import 'package:flutter/material.dart';
import 'package:komparo/UI/pages/HomePage.dart';
import 'package:komparo/UI/theme/KomparoTheme.dart';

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

