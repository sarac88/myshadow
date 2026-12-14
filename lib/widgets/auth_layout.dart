import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import 'moon_orb.dart';
import 'wordmark.dart';

/// El armazón que comparten Iniciar sesión y Crear cuenta:
/// resplandor, cabecera y scroll. Lo de en medio lo pone cada pantalla.
class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String title;
  final String subtitle;

  /// El formulario y los botones, debajo de la cabecera.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Scaffold(
      body: Stack(
        children: [
          // El resplandor que entra por arriba.
          Align(
            alignment: const Alignment(0, -1.3),
            child: Container(
              width: 420,
              height: 420,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    palette.accentDeep.withValues(alpha: 0.35),
                    palette.accentDeep.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(26, 14, 26, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const MoonOrb(size: 54),
                  const SizedBox(height: 16),
                  const Wordmark(),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    style: styles.displayLarge?.copyWith(fontSize: 34),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: styles.bodyMedium?.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 32),

                  // Y aquí se desparrama lo que traiga cada pantalla.
                  ...children,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Texto lavanda que se puede tocar.
class LinkText extends StatelessWidget {
  const LinkText({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppPalette.of(context).accent,
        ),
      ),
    );
  }
}

/// El ojo que muestra u oculta la contraseña.
class PasswordToggle extends StatelessWidget {
  const PasswordToggle({
    super.key,
    required this.visible,
    required this.onTap,
  });

  final bool visible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        visible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        size: 20,
        color: AppPalette.of(context).onSurfaceMuted,
      ),
    );
  }
}

/// «¿No tienes cuenta? Crear cuenta», centrado al final.
class AuthFooter extends StatelessWidget {
  const AuthFooter({
    super.key,
    required this.question,
    required this.action,
    required this.onTap,
  });

  final String question;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            question,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14,
            ),
          ),
          LinkText(label: action, onTap: onTap),
        ],
      ),
    );
  }
}

/// El aviso rojo de los formularios de acceso.
class AuthError extends StatelessWidget {
	const AuthError({super.key, required this.message});

	final String message;

	@override
	Widget build(BuildContext context) {
		final palette = AppPalette.of(context);

		return Container(
		width: double.infinity,
		padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
		decoration: BoxDecoration(
			borderRadius: BorderRadius.circular(14),
			color: Colors.redAccent.withValues(alpha: 0.12),
			border: Border.all(color: Colors.redAccent.withValues(alpha: 0.4)),
		),
		child: Row(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
			const Icon(Icons.error_outline_rounded,
				size: 19, color: Colors.redAccent),
			const SizedBox(width: 10),
			Expanded(
				child: Text(
				message,
				style: Theme.of(context).textTheme.bodyMedium?.copyWith(
					fontSize: 13,
					color: palette.onSurface,
				),
				),
			),
			],
		),
		);
	}
}