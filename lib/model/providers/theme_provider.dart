import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_provider.g.dart';

@Riverpod(keepAlive: true)
class ThemeNotifier extends _$ThemeNotifier {


  @override
  ThemeMode build(){
    _load();
    return ThemeMode.system;
  }

  Future<void> _load() async{
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('theme');
    if (saved !=null) state=ThemeMode.values.byName(saved);
  }

  Future<void> setMode(ThemeMode theme) async{
    state=theme;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', theme.name);
  }

}
