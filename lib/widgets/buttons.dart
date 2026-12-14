import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

/// Botón principal: píldora llena, con resplandor cuando está activo.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.enabled = true,
	this.icon,
	this.loading = false,
  });

  final String label;
  final IconData? icon;
  final VoidCallback onTap;
  final bool enabled;
  final bool loading;
  @override
  Widget build(BuildContext context) {
	final iconData = icon;
	final palette = AppPalette.of(context);
	final isEnabled = enabled && !loading;

    return Opacity(
      opacity: isEnabled ? 1.0 : 0.45,
      child: GestureDetector(
        onTap: isEnabled ? onTap : null,
        child: Container(
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: LinearGradient(
              colors: [palette.buttonStart, palette.buttonEnd],
            ),
            boxShadow: isEnabled
                ? [
                    BoxShadow(
                      color: palette.buttonEnd.withValues(alpha: 0.28),
                      blurRadius: 26,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
        	child: loading
              ? SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.2,
                    color: palette.onButton,
                  ),
                )
              : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (iconData != null) ...[
                Icon(iconData, size: 18, color: palette.onButton),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: palette.onButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Botón secundario: píldora con solo contorno.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    this.icon,
    required this.onTap,
    this.enabled = true,
  });

  final String label;
  final IconData? icon;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
	final iconData = icon;
	final palette = AppPalette.of(context);

    return Opacity(
      opacity: enabled ? 1.0 : 0.45,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: Container(
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: palette.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (iconData != null) ...[
                Icon(iconData, size: 18, color: palette.onSurface),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: palette.onSurface),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
