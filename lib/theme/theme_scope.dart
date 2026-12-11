import 'package:flutter/material.dart';

/// Lleva el tema actual a cualquier punto del árbol, por hondo que esté.
class ThemeScope extends InheritedWidget {
  const ThemeScope({
    super.key,
    required this.mode,
    required this.onModeChanged,
    required super.child,
  });

  final ThemeMode mode;
  final ValueChanged<ThemeMode> onModeChanged;

  bool get isDark => mode == ThemeMode.dark;

  void toggle() {
    onModeChanged(isDark ? ThemeMode.light : ThemeMode.dark);
  }

  /// El mismo patrón que Theme.of(context) o Navigator.of(context).
  static ThemeScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ThemeScope>();
    assert(scope != null, 'Falta un ThemeScope por encima de este widget');
    return scope!;
  }

  /// Si el modo no ha cambiado, no hace falta redibujar a nadie.
  @override
  bool updateShouldNotify(ThemeScope oldWidget) => oldWidget.mode != mode;
}