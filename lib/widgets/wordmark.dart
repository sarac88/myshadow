import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// El logotipo: "MY" en luz de luna, "SHADOW" en lavanda y negrita.
class Wordmark extends StatelessWidget {
  const Wordmark({super.key, this.fontSize = 12, this.letterSpacing = 2.4});

  final double fontSize;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      const TextSpan(
        children: [
          TextSpan(text: 'MY'),
          TextSpan(
            text: 'SHADOW',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.lavender,
            ),
          ),
        ],
      ),
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        fontSize: fontSize,
        letterSpacing: letterSpacing,
        color: AppColors.lightMoon,
      ),
    );
  }
}