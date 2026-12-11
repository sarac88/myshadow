import 'package:flutter/material.dart';
import 'package:my_shadow/widgets/theme_toggle_button.dart';

import '../theme/app_palette.dart';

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
    final palette = AppPalette.of(context);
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
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          color: palette.accent,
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
        const ThemeToggleButton(),
      ],
    );
  }
}