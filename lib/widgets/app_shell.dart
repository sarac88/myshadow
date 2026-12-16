import 'dart:ui';

import 'package:flutter/material.dart';

import '../models/dream.dart';
import '../screens/explore_screen.dart';
import '../screens/home_screen.dart';
import '../screens/journal_screen.dart';
import '../screens/profile_screen.dart';
import '../services/dreams_service.dart';
import '../theme/app_palette.dart';
import '../utils/layout.dart';

/// El armazón de la app: contiene las 4 pantallas y la barra inferior,
/// y recuerda cuál está activa.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
	/// Qué pestaña está seleccionada (0 = Inicio).
	int _currentIndex = 0;

	/// ruedecita de carga al cambiar de pestaña.
	late final Stream<List<Dream>> _dreams =
		DreamsService.instance.watchDreams();

	void _onTabTapped(int index) {
		setState(() {
		_currentIndex = index;
		});
	}

	/// Manda un sueño nuevo a Firestore y devuelve su id.
	String _addDream(Dream dream) {
		return DreamsService.instance.addDream(dream);
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			extendBody: true,
			body: StreamBuilder<List<Dream>>(
				stream: _dreams,
				builder: (context, snapshot) {
				if (snapshot.hasError) return const _LoadError();

				// Todavía no ha llegado nada: primera carga.
				if (!snapshot.hasData) return const _Loading();

				final dreams = snapshot.data!;

				return IndexedStack(
					index: _currentIndex,
					children: [
					HomeScreen(
						onDreamCreated: _addDream,
						onOpenJournal: () => _onTabTapped(1),
					),
					JournalScreen(dreams: dreams),
					ExploreScreen(dreams: dreams),
					ProfileScreen(dreams: dreams),
					],
				);
				},
			),
			bottomNavigationBar: _NavBar(
				currentIndex: _currentIndex,
				onTap: _onTabTapped,
			),
		);
	}
}

/// La píldora flotante con las cuatro pestañas.
class _NavBar extends StatelessWidget {
	const _NavBar({required this.currentIndex, required this.onTap});

	final int currentIndex;
	final ValueChanged<int> onTap;

	@override
	Widget build(BuildContext context) {
		final palette = AppPalette.of(context);

		Widget bar = ColoredBox(
		color: palette.navSurface,
		child: Row(
			mainAxisAlignment: MainAxisAlignment.spaceAround,
			children: [
			_NavItem(
				icon: Icons.home_outlined,
				label: 'Inicio',
				isSelected: currentIndex == 0,
				onTap: () => onTap(0),
			),
			_NavItem(
				icon: Icons.menu_book_outlined,
				label: 'Diario',
				isSelected: currentIndex == 1,
				onTap: () => onTap(1),
			),
			_NavItem(
				icon: Icons.explore_outlined,
				label: 'Explora',
				isSelected: currentIndex == 2,
				onTap: () => onTap(2),
			),
			_NavItem(
				icon: Icons.person_outline,
				label: 'Perfil',
				isSelected: currentIndex == 3,
				onTap: () => onTap(3),
			),
			],
		),
		);

		if (palette.navSurface.a < 1) {
		bar = BackdropFilter(
			filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
			child: bar,
		);
		}

		return SafeArea(
		child: Container(
			height: kNavBarHeight,
			margin: const EdgeInsets.fromLTRB(16, 0, 16, kNavBarMargin),
			clipBehavior: Clip.antiAlias,
			decoration: BoxDecoration(
			borderRadius: BorderRadius.circular(32),
			border: Border.all(color: palette.navBorder),
			),
			child: bar,
		),
		);
	}
}

/// Una pestaña. Si está activa, se expande y muestra su nombre.
class _NavItem extends StatelessWidget {
	const _NavItem({
		required this.icon,
		required this.label,
		required this.isSelected,
		required this.onTap,
	});

	final IconData icon;
	final String label;
	final bool isSelected;
	final VoidCallback onTap;

	@override
	Widget build(BuildContext context) {
		final palette = AppPalette.of(context);

		return GestureDetector(
		onTap: onTap,
		// Hace que también responda al tocar los huecos transparentes.
		behavior: HitTestBehavior.opaque,
		child: AnimatedContainer(
			duration: const Duration(milliseconds: 220),
			curve: Curves.easeOut,
			padding: EdgeInsets.symmetric(
			horizontal: isSelected ? 18 : 14,
			vertical: 10,
			),
			decoration: BoxDecoration(
			color: isSelected ? palette.softFill : Colors.transparent,
			borderRadius: BorderRadius.circular(24),
			),
			child: Row(
			mainAxisSize: MainAxisSize.min,
			children: [
				Icon(
				icon,
				size: 22,
				color: isSelected
					? palette.accent
					: palette.onSurface.withValues(alpha: 0.90),
				),

				// Dart permite meter un "if" dentro de una lista.
				if (isSelected) ...[
				const SizedBox(width: 8),
				Text(
					label,
					style: Theme.of(context).textTheme.titleMedium
						?.copyWith(fontSize: 15, color: palette.accent),
				),
				],
			],
			),
		),
		);
	}
}

/// Mientras llega la primera tanda de sueños.
class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(color: AppPalette.of(context).accent),
    );
  }
}


class _LoadError extends StatelessWidget {
  const _LoadError();

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 34,
              color: palette.onSurfaceMuted,
            ),
            const SizedBox(height: 16),
            Text(
              'No hemos podido traer tus sueños',
              textAlign: TextAlign.center,
              style: styles.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Revisa tu conexión. Lo que escribas ahora se guardará '
              'igual y se sincronizará cuando vuelvas.',
              textAlign: TextAlign.center,
              style: styles.bodyMedium?.copyWith(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
