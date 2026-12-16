import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Las preferencias de la app, en un único sitio.
class Preferences {
  Preferences._internal();

  static final Preferences _instance = Preferences._internal();

  static Preferences get instance => _instance;

  late SharedPreferencesWithCache _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferencesWithCache.create(
      cacheOptions: SharedPreferencesWithCacheOptions(),
    );
  }

  // --- Tema ---------------------------------------------------------

  ThemeMode get themeMode {
    final saved = _prefs.getString('theme_mode');

    // Si no hay nada guardado, o lo guardado no se reconoce, oscuro.
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == saved,
      orElse: () => ThemeMode.dark,
    );
  }

  set themeMode(ThemeMode mode) => _prefs.setString('theme_mode', mode.name);
}