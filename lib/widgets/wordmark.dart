import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

/// El logotipo: "MY" en el color del texto y "SHADOW" en el acento, en negrita.
class Wordmark extends StatelessWidget {
  const Wordmark({super.key, this.fontSize = 12, this.letterSpacing = 2.4});

  final double fontSize;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return Text.rich(
      TextSpan(
        children: [
          const TextSpan(text: 'MY'),
          TextSpan(
            text: 'SHADOW',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: palette.accent,
            ),
          ),
        ],
      ),
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        fontSize: fontSize,
        letterSpacing: letterSpacing,
        color: palette.onSurface,
      ),
    );
  }
}