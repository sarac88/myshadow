import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Alto de la barra de navegación flotante.
const double kNavBarHeight = 64;

/// Margen entre la barra y el borde inferior.
const double kNavBarMargin = 12;

/// Margen lateral estándar de las pantallas, el del diseño en Figma.
const double kScreenMargin = 26;

/// Aire entre el último elemento de una pantalla y la barra flotante,
/// para que no se queden pegados.
const double kNavBarGap = 24;

/// Espacio que hay que dejar libre abajo para que la barra flotante
/// no tape el contenido, con su aire ya incluido.
double navBarSpace(BuildContext context) {
  final media = MediaQuery.of(context);

  // Con el teclado abierto, la barra NO sube con él: el Scaffold la deja
  // en el fondo de la pantalla y el teclado la tapa entera. Reservarle
  // sitio entonces no protege nada, solo abre un hueco vacío encima del
  // teclado. Dejamos el aire y nada más.
  //
  // Y hay que preguntárselo a la ventana, no al MediaQuery de aquí: al
  // encoger el cuerpo para el teclado, el Scaffold da el trabajo por
  // hecho y deja sus viewInsets a cero para todo lo que hay dentro.
  final keyboard = MediaQueryData.fromView(View.of(context)).viewInsets.bottom;
  if (keyboard > 0) return kNavBarGap;

  // Con extendBody: true, el Scaffold nos cuenta en padding.bottom lo que
  // mide de verdad la barra. Es mejor que calcularlo a mano: si algún día
  // cambia su alto o su margen, esto se entera solo.
  final measured = media.padding.bottom;

  // La cuenta a mano, por si esta función se usa fuera del armazón.
  final byHand = kNavBarHeight + kNavBarMargin + media.viewPadding.bottom;

  return math.max(measured, byHand) + kNavBarGap;
}
