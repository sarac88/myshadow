import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Los colores de marca, expresados como roles en vez de como valores.
///
/// Cada pantalla pregunta por el rol ("el fondo de una tarjeta") y no por
/// el color ("violeta oscuro"), así que al cambiar de tema no hay que
/// tocar ni una línea de las pantallas.
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.backgroundTop,
    required this.surface,
    required this.cardSurface,
    required this.border,
    required this.track,
    required this.onSurface,
    required this.onSurfaceMuted,
    required this.accent,
    required this.accentDeep,
    required this.accentSoft,
    required this.onAccentSoft,
    required this.badge,
    required this.onBadge,
    required this.highlight,
    required this.buttonStart,
    required this.buttonEnd,
    required this.onButton,
    required this.navSurface,
    required this.navBorder,
    required this.softFill,
	required this.cardBorder,
    required this.stardust,
  });

  // Fondo y superficies
  final Color background;     // el fondo de la pantalla
  final Color backgroundTop;  // el extremo superior del degradado
  final Color surface;        // campos, chips inactivos, tarjetas menores
  final Color cardSurface;    // las tarjetas de contenido de Diario,
                              // Explora y Perfil. En oscuro es igual que
                              // surface; en claro es blanco, para que se
                              // despeguen del fondo crema.
  final Color border;         // bordes, separadores y rellenos suaves
  final Color track;          // la pista de las barras de progreso

  // Texto
  final Color onSurface;       // texto principal
  final Color onSurfaceMuted;  // texto secundario

  // Acento
  final Color accent;        // el color de marca de cada tema
  final Color accentDeep;    // el resplandor de fondo
  final Color stardust;      // el campo de estrellas
  final Color accentSoft;    // relleno de chips y segmentos activos
  final Color onAccentSoft;  // su texto
  final Color badge;         // círculo del numeral romano
  final Color onBadge;       // su texto
  final Color highlight;     // la función psicológica dominante

  // Botón principal
  final Color buttonStart;
  final Color buttonEnd;
  final Color onButton;

  // Barra de navegación flotante
  final Color navSurface;
  final Color navBorder;

  // Rellenos que solo existen en un tema
  final Color softFill;    // pastilla del nav activo, círculo del micro
  final Color cardBorder;  // contorno que las tarjetas solo tienen en claro

  static AppPalette of(BuildContext context) =>
      Theme.of(context).extension<AppPalette>()!;

  static final AppPalette dark = AppPalette(
    background: AppColors.night,
    backgroundTop: AppColors.indigo,
    surface: AppColors.surface,
    // En oscuro no hay distinción: el contraste ya lo da el fondo negro.
    cardSurface: AppColors.surface,
    border: AppColors.lightMoon.withValues(alpha: 0.22),
    track: AppColors.lightMoon.withValues(alpha: 0.12),
    onSurface: AppColors.lightMoon,
    onSurfaceMuted: AppColors.lightMoon.withValues(alpha: 0.70),
    accent: AppColors.lavender,
    accentDeep: AppColors.violet,
    stardust: AppColors.lightMoon,
    accentSoft: AppColors.lavender,
    onAccentSoft: AppColors.night,
    badge: AppColors.violet.withValues(alpha: 0.22),
    onBadge: AppColors.lavender,
    highlight: AppColors.spark,
    buttonStart: AppColors.lightMoon,
    buttonEnd: AppColors.spark,
    onButton: AppColors.night,
    navSurface: AppColors.indigo,
    navBorder: AppColors.lightMoon.withValues(alpha: 0.10),
    softFill: AppColors.violet.withValues(alpha: 0.32),
	cardBorder: Colors.transparent,
  );

  static final AppPalette light = AppPalette(
    background: AppColors.linen,
    backgroundTop: AppColors.linen,
    surface: AppColors.parchment,
    cardSurface: AppColors.paper,
    border: AppColors.sand,
    track: AppColors.sand,
    onSurface: AppColors.bistre,
    onSurfaceMuted: AppColors.taupe,
    accent: AppColors.terracotta,
    accentDeep: AppColors.spark,
    stardust: AppColors.blush,
    accentSoft: AppColors.clay,
    onAccentSoft: AppColors.terracotta,
    badge: AppColors.spark,
    onBadge: AppColors.terracotta,
    highlight: AppColors.terracotta,
    buttonStart: AppColors.bistre,
    buttonEnd: AppColors.bistre,
    onButton: AppColors.spark,
    navSurface: Colors.white.withValues(alpha: 0.55),
    navBorder: Colors.white.withValues(alpha: 0.80),
    softFill: Colors.transparent,
    cardBorder: AppColors.sand,
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? backgroundTop,
    Color? surface,
    Color? cardSurface,
    Color? border,
    Color? track,
    Color? onSurface,
    Color? onSurfaceMuted,
    Color? accent,
    Color? accentDeep,
    Color? stardust,
    Color? accentSoft,
    Color? onAccentSoft,
    Color? badge,
    Color? onBadge,
    Color? highlight,
    Color? buttonStart,
    Color? buttonEnd,
    Color? onButton,
    Color? navSurface,
    Color? navBorder,
    Color? softFill,
    Color? cardBorder,
  }) {
    return AppPalette(
      background: background ?? this.background,
      backgroundTop: backgroundTop ?? this.backgroundTop,
      surface: surface ?? this.surface,
      cardSurface: cardSurface ?? this.cardSurface,
      border: border ?? this.border,
      track: track ?? this.track,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceMuted: onSurfaceMuted ?? this.onSurfaceMuted,
      accent: accent ?? this.accent,
      accentDeep: accentDeep ?? this.accentDeep,
      stardust: stardust ?? this.stardust,
      accentSoft: accentSoft ?? this.accentSoft,
      onAccentSoft: onAccentSoft ?? this.onAccentSoft,
      badge: badge ?? this.badge,
      onBadge: onBadge ?? this.onBadge,
      highlight: highlight ?? this.highlight,
      buttonStart: buttonStart ?? this.buttonStart,
      buttonEnd: buttonEnd ?? this.buttonEnd,
      onButton: onButton ?? this.onButton,
      navSurface: navSurface ?? this.navSurface,
      navBorder: navBorder ?? this.navBorder,
      softFill: softFill ?? this.softFill,
      cardBorder: cardBorder ?? this.cardBorder,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      backgroundTop: Color.lerp(backgroundTop, other.backgroundTop, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      border: Color.lerp(border, other.border, t)!,
      track: Color.lerp(track, other.track, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      onSurfaceMuted: Color.lerp(onSurfaceMuted, other.onSurfaceMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentDeep: Color.lerp(accentDeep, other.accentDeep, t)!,
      stardust: Color.lerp(stardust, other.stardust, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      onAccentSoft: Color.lerp(onAccentSoft, other.onAccentSoft, t)!,
      badge: Color.lerp(badge, other.badge, t)!,
      onBadge: Color.lerp(onBadge, other.onBadge, t)!,
      highlight: Color.lerp(highlight, other.highlight, t)!,
      buttonStart: Color.lerp(buttonStart, other.buttonStart, t)!,
      buttonEnd: Color.lerp(buttonEnd, other.buttonEnd, t)!,
      onButton: Color.lerp(onButton, other.onButton, t)!,
      navSurface: Color.lerp(navSurface, other.navSurface, t)!,
      navBorder: Color.lerp(navBorder, other.navBorder, t)!,
      softFill: Color.lerp(softFill, other.softFill, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
    );
  }
}