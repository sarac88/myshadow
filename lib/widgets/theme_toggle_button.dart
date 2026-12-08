import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// El botón redondo de la luna que llevan todas las cabeceras.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {}, // Paso 11: cambiar entre tema claro y oscuro.
      child: Container(
        width: 50,
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.violet.withValues(alpha: 0.28),
        ),
        child: const Icon(
          Icons.nightlight_sharp,
          size: 22,
          color: AppColors.lightMoon,
        ),
      ),
    );
  }
}