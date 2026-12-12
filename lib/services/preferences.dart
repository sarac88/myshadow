import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Las preferencias de la app, en un único sitio.
class Preferences {
  // Constructor privado: nadie de fuera puede crear otra.
  Preferences._internal();

  static final Preferences _instance = Preferences._internal();

  /// La única instancia que existe en toda la app.
  static Preferences get instance => _instance;

  late SharedPreferencesWithCache _prefs;

  /// Hay que llamarlo una vez al arrancar, antes de leer nada.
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