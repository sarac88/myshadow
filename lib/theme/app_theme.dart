import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_shadow/theme/app_palette.dart';

import 'app_colors.dart';

class AppTheme {
  	AppTheme._();

	/// El tema oscuro.
	static ThemeData get dark => _build(AppPalette.dark, Brightness.dark);

	/// El tema claro.
	static ThemeData get light => _build(AppPalette.light, Brightness.light);

	static ThemeData _build(AppPalette palette, Brightness brightness) {
		final base = ThemeData(brightness: brightness, useMaterial3: true);

		return base.copyWith(
		scaffoldBackgroundColor: palette.background,

		// Aquí enganchamos nuestra paleta al tema.
		extensions: [palette],

		colorScheme: ColorScheme.fromSeed(
			seedColor: palette.accentDeep,
			brightness: brightness,
		).copyWith(
			primary: palette.accentDeep,
			onPrimary: palette.onSurface,
			secondary: palette.accent,
			surface: palette.surface,
			onSurface: palette.onSurface,
		),

		textTheme: _buildTextTheme(base.textTheme, palette),

		inputDecorationTheme: InputDecorationTheme(
			filled: true,
			fillColor: palette.surface,
			contentPadding: const EdgeInsets.symmetric(
			horizontal: 17,
			vertical: 16,
			),
			hintStyle: GoogleFonts.nunitoSans(
			fontSize: 15,
			color: palette.onSurface.withValues(alpha: 0.32),
			),
			enabledBorder: _inputBorder(
			palette.onSurface.withValues(alpha: 0.10),
			),
			focusedBorder: _inputBorder(palette.accent, 1.4),
			errorBorder: _inputBorder(AppColors.error),
			focusedErrorBorder: _inputBorder(AppColors.error, 1.4),
			errorStyle: GoogleFonts.nunitoSans(
			fontSize: 12,
			color: AppColors.error,
			),
		),
		);
	}

	static TextTheme _buildTextTheme(TextTheme base, AppPalette palette) {
		// 1) Todo el texto pasa a Nunito Sans.
		final sans = GoogleFonts.nunitoSansTextTheme(base);

		// 2) Y encima sobrescribimos los estilos concretos que nos interesan.
		return sans.copyWith(
		// Titular grande: «¿Qué soñaste anoche?»
		displayLarge: GoogleFonts.cormorantGaramond(
			fontSize: 44,
			fontWeight: FontWeight.w500,
			height: 1.15,
			color: palette.onSurface,
		),

		// Titular de pantalla: «Diario de sueños», «Explora»
		headlineMedium: GoogleFonts.cormorantGaramond(
			fontSize: 30,
			fontWeight: FontWeight.w500,
			color: palette.onSurface,
		),

		// Títulos de sección y de tarjeta.
		titleMedium: GoogleFonts.nunitoSans(
			fontSize: 17,
			fontWeight: FontWeight.w700,
			color: palette.onSurface,
		),

		// Texto normal.
		bodyMedium: GoogleFonts.nunitoSans(
			fontSize: 15,
			height: 1.5,
			color: palette.onSurface.withValues(alpha: 0.80),
		),

		// La marca: MYSHADOW en mayúsculas espaciadas.
		labelLarge: GoogleFonts.nunitoSans(
			fontSize: 12,
			fontWeight: FontWeight.w600,
			letterSpacing: 2.4,
			color: palette.onSurface,
		),
		);
	}

    /// El contorno de los campos. Es el mismo en los cuatro estados:
	/// solo cambian el color y el grosor.
	static OutlineInputBorder _inputBorder(Color color, [double width = 1]) {
		return OutlineInputBorder(
		borderRadius: BorderRadius.circular(16),
		borderSide: BorderSide(color: color, width: width),
		);
	}
}
