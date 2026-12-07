import 'package:flutter/material.dart';

import '../utils/layout.dart';

/// Título de sección, con una pista opcional a la derecha.
/// Incluye el margen lateral estándar de las pantallas.
class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title, this.hint});

  final String title;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final hintText = hint;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kScreenMargin),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: styles.titleMedium?.copyWith(fontSize: 18),
            ),
          ),
          if (hintText != null)
            Text(hintText, style: styles.bodyMedium?.copyWith(fontSize: 13)),
        ],
      ),
    );
  }
}