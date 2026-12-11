import 'package:flutter/material.dart';

/// La luna de MyShadow. Cada tema tiene la suya.
///
/// En oscuro, una luna clara con el halo violeta ya dibujado dentro del PNG.
/// En claro, el símbolo en negro sobre el fondo crema.
class MoonOrb extends StatelessWidget {
  const MoonOrb({super.key, this.size = 80});

  final double size;

  @override
  Widget build(BuildContext context) {
    // Aquí no cambia un color sino el archivo entero, así que no
    // preguntamos a la paleta: basta con saber en qué modo estamos.
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Image.asset(
      isDark ? 'assets/images/moon.png' : 'assets/images/moon-light.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }
}
