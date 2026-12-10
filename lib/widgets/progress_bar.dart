import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Barra de progreso fina y redondeada.
class ProgressBar extends StatelessWidget {
  const ProgressBar({
    super.key,
    required this.value,
    required this.color,
    this.height = 6,
  });

  /// De 0.0 a 1.0.
  final double value;
  final Color color;

  /// El grosor. En el Perfil son 6; en la splash, 3.
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: LinearProgressIndicator(
        value: value,
        minHeight: height,
        backgroundColor: AppColors.lightMoon.withValues(alpha: 0.12),
        // El color se pide como animación; esta nunca se mueve.
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}