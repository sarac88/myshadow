import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// La cabecera que comparten Diario, Explora y Perfil.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.titleAccent,
  });

  /// Parte normal del título: "Diario de ".
  final String title;

  /// Parte en itálica lavanda: "sueños". Si es null, no se dibuja.
  final String? titleAccent;

  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final accent = titleAccent;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: title),
                    if (accent != null)
                      TextSpan(
                        text: accent,
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          color: AppColors.lavender,
                        ),
                      ),
                  ],
                ),
                style: styles.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(subtitle, style: styles.bodyMedium?.copyWith(fontSize: 13)),
            ],
          ),
        ),
        const _ThemeToggleButton(),
      ],
    );
  }
}

class _ThemeToggleButton extends StatelessWidget {
  const _ThemeToggleButton();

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
