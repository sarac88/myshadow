import 'dart:ui';

import 'package:flutter/material.dart';

import '../data/mock_dreams.dart';
import '../models/dream.dart';
import '../screens/explore_screen.dart';
import '../screens/home_screen.dart';
import '../screens/journal_screen.dart';
import '../screens/profile_screen.dart';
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

  /// Todos los sueños de la app. Copia mutable de los de ejemplo.
  final List<Dream> _dreams = List.of(mockDreams);

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  /// Añade un sueño nuevo al principio de la lista.
  void _addDream(Dream dream) {
    setState(() {
      _dreams.insert(0, dream);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Ya no puede ser "static const": las pantallas reciben datos
    // y funciones que cambian en cada build.
    final screens = <Widget>[
      HomeScreen(
        onDreamCreated: _addDream,
        onOpenJournal: () => _onTabTapped(1),
      ),
      JournalScreen(dreams: _dreams),
      ExploreScreen(dreams: _dreams),
      ProfileScreen(dreams: _dreams),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: screens),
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

    // El desenfoque solo se ve si la barra deja pasar lo que hay detrás.
    // Eso pasa en el tema claro (blanco al 55%); en el oscuro es indigo
    // opaco, así que allí nos ahorramos un efecto que nadie vería.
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
        // El recorte es obligatorio: sin él, el BackdropFilter desenfocaría
        // la pantalla entera y no solo lo que queda detrás de la barra.
        // El borde lo pinta el Container por fuera, para que el recorte
        // no se lo coma por los bordes.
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
