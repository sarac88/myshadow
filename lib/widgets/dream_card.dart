import 'package:flutter/material.dart';

import '../models/dream.dart';
import '../theme/app_palette.dart';
import '../utils/dates.dart';

class DreamCard extends StatelessWidget {
  const DreamCard({super.key, required this.dream, required this.onTap});

  final Dream dream;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.fromLTRB(18, 16, 10, 18),
        decoration: BoxDecoration(
          color: palette.cardSurface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    formatCardDate(dream.createdAt),
                    style: text.labelLarge?.copyWith(
                      fontSize: 11,
                      letterSpacing: 1.6,
                      color: palette.accent,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(dream.title, style: text.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    // Los saltos de línea estropean el extracto de 2 líneas.
                    dream.body.replaceAll('\n', ' '),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodyMedium?.copyWith(fontSize: 13.5),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right_rounded,
              color: palette.onSurfaceMuted,
            ),
          ],
        ),
      ),
    );
  }
}
