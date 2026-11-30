import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/moon_orb.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // El degradado de tu diseño: Índigo arriba, Noche abajo.
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.indigo, AppColors.night],
          stops: [0.0, 0.55],
        ),
      ),
      child: SafeArea(
        // Abajo no, porque de eso ya se ocupa la barra de navegación.
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const _Header(),
              const SizedBox(height: 44),
              const MoonOrb(),
              const SizedBox(height: 22),
              const _Greeting(name: 'Sara'),

              // Aquí vendrán el campo de texto y los botones (3d y 3e).
            ],
          ),
        ),
      ),
    );
  }
}

/// MYSHADOW a la izquierda, la fecha de hoy a la derecha.
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final label = Theme.of(context).textTheme.labelLarge;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('MYSHADOW', style: label),
        Text(
          _formatShortDate(DateTime.now()),
          style: label?.copyWith(
            color: AppColors.lightMoon.withValues(alpha: 0.55),
          ),
        ),
      ],
    );
  }
}

/// El saludo según la hora y el titular de la pantalla.
class _Greeting extends StatelessWidget {
  const _Greeting({required this.name});

  final String name;

  /// Un "getter": se usa como si fuera una variable, pero calcula su valor.
  String get _salutation {
    final hour = DateTime.now().hour;
    if (hour < 6) return 'Buenas noches';
    if (hour < 13) return 'Buenos días';
    if (hour < 21) return 'Buenas tardes';
    return 'Buenas noches';
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          '$_salutation, $name',
          style: text.bodyMedium,
        ),
        const SizedBox(height: 10),
        Text(
          '¿Qué soñaste',
          style: text.displayLarge,
          textAlign: TextAlign.center,
        ),
        Text(
          'anoche?',
          style: text.displayLarge?.copyWith(
            fontStyle: FontStyle.italic,
            color: AppColors.lavender,
          ),
        ),
      ],
    );
  }
}

const List<String> _monthLabels = [
  'ENE', 'FEB', 'MAR', 'ABR', 'MAY', 'JUN',
  'JUL', 'AGO', 'SEP', 'OCT', 'NOV', 'DIC',
];

/// Convierte un DateTime en "12 NOV".
String _formatShortDate(DateTime date) {
  return '${date.day} ${_monthLabels[date.month - 1]}';
}