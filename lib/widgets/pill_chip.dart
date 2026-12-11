import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

/// Píldora de filtro: etiquetas del Diario y categorías de Explora.
class PillChip extends StatelessWidget {
  const PillChip({
    super.key,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: isActive ? palette.accentSoft : palette.surface,
            borderRadius: BorderRadius.circular(21),
            border: Border.all(
              color: isActive ? palette.accentSoft : palette.border,
            ),
          ),
          child: Text(
            label,
            style: styles.bodyMedium?.copyWith(
              fontSize: 14,
              color: isActive ? palette.onAccentSoft : palette.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
