import 'package:flutter/material.dart';

import '../models/dream.dart';
import '../theme/app_colors.dart';
import '../utils/dates.dart';

class DreamCard extends StatelessWidget {
  const DreamCard({super.key, required this.dream, required this.onTap});

  final Dream dream;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.fromLTRB(18, 16, 10, 18),
        decoration: BoxDecoration(
          color: AppColors.surface,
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
                      color: AppColors.lavender.withValues(alpha: 0.85),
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
              color: AppColors.lightMoon.withValues(alpha: 0.4),
            ),
          ],
        ),
      ),
    );
  }
}
