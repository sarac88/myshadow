import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../theme/theme_scope.dart';

/// El botón redondo que cambia entre tema claro y oscuro.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeScope.of(context);
    final palette = AppPalette.of(context);

    return GestureDetector(
      onTap: theme.toggle,
      child: Container(
        width: 50,
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: palette.accentDeep.withValues(alpha: 0.28),
        ),
        child: Icon(
          theme.isDark ? Icons.nightlight_sharp : Icons.wb_sunny_rounded,
          size: 22,
          color: palette.onSurface,
        ),
      ),
    );
  }
}