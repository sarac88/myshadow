import 'package:flutter/material.dart';

/// La luna de MyShadow.
/// El halo violeta ya viene dibujado dentro del propio PNG.
class MoonOrb extends StatelessWidget {
  const MoonOrb({super.key, this.size = 80});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/moon.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }
}
