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

class RemovableChip extends StatelessWidget {
	const RemovableChip({
		super.key,
		required this.label,
		required this.onRemove,
	});

	final String label;
	final VoidCallback onRemove;

	@override
	Widget build(BuildContext context) {
		final styles = Theme.of(context).textTheme;
		final palette = AppPalette.of(context);

		return Container(
		padding: const EdgeInsets.fromLTRB(14, 7, 8, 7),
		decoration: BoxDecoration(
			color: palette.accentSoft,
			borderRadius: BorderRadius.circular(21),
		),
		child: Row(
			mainAxisSize: MainAxisSize.min,
			children: [
			Text(
				label,
				style: styles.bodyMedium?.copyWith(
				fontSize: 13.5,
				color: palette.onAccentSoft,
				),
			),
			const SizedBox(width: 4),
			GestureDetector(
				onTap: onRemove,
				// La equis es diminuta: el padding le da área tocable.
				behavior: HitTestBehavior.opaque,
				child: Padding(
				padding: const EdgeInsets.all(3),
				child: Icon(
					Icons.close_rounded,
					size: 15,
					color: palette.onAccentSoft,
				),
				),
			),
			],
		),
		);
	}
}
