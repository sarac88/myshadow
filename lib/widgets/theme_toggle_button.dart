import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/theme_scope.dart';

/// El botón que cambia entre el tema claro y el oscuro.
/// Luna de noche, sol de día.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = ThemeScope.of(context);
    final palette = AppPalette.of(context);

    return IconButton(
      onPressed: scope.toggle,
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: Icon(
          scope.isDark ? Icons.dark_mode : Icons.light_mode,
          // Sin la clave vería dos Icon y no animaría el cambio.
          key: ValueKey(scope.isDark),
          size: 22,
          color: palette.onSurfaceMuted,
        ),
      ),
      // El tooltip hace de etiqueta para los lectores de pantalla.
      tooltip: scope.isDark
          ? 'Cambiar al tema claro'
          : 'Cambiar al tema oscuro',
      // Por defecto un IconButton ocupa 48 y estiraría las cabeceras.
      // 44 es el mínimo que se puede tocar con el dedo sin fallar.
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 44, height: 44),
    );
  }
}
