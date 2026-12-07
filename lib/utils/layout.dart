import 'package:flutter/material.dart';

/// Alto de la barra de navegación flotante.
const double kNavBarHeight = 64;

/// Margen entre la barra y el borde inferior.
const double kNavBarMargin = 12;

/// Margen lateral estándar de las pantallas, el del diseño en Figma.
const double kScreenMargin = 26;

/// Espacio que hay que dejar libre abajo para que la barra flotante
/// no tape el contenido. Incluye la zona segura del dispositivo,
/// que cambia según el móvil.
double navBarSpace(BuildContext context) {
  return kNavBarHeight +
      kNavBarMargin +
      MediaQuery.viewPaddingOf(context).bottom;
}
