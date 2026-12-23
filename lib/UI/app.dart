import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komparo/model/providers/theme_provider.dart';
import 'package:komparo/UI/behaviors/app_localizations.dart';
import 'package:komparo/UI/aspects/komparo_theme.dart';
import 'package:komparo/UI/utils/auth_gate.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const String appTitle = 'Komparo';
    return MaterialApp(
      title: appTitle,
      theme: KomparoTheme.light,
      darkTheme: KomparoTheme.dark,
      themeMode: ref.watch(themeProvider),
      debugShowCheckedModeBanner: false,
      home: const AuthGate(),
      supportedLocales: const [
        Locale('en'),
        Locale('it'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
    );
  }
}
