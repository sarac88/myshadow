import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  	AppTheme._();

	/// El tema oscuro de MyShadow.
	static ThemeData get dark {
		final base = ThemeData.dark(useMaterial3: true);

		return base.copyWith(
			scaffoldBackgroundColor: AppColors.night,

			// La paleta que usan los widgets de Material por defecto.
			colorScheme: const ColorScheme.dark(
				primary: AppColors.violet,
				onPrimary: AppColors.lightMoon,
				secondary: AppColors.lavender,
				onSecondary: AppColors.night,
				surface: AppColors.surface,
				onSurface: AppColors.lightMoon,
			),

			textTheme: _buildTextTheme(base.textTheme),
				inputDecorationTheme: InputDecorationTheme(
				filled: true,
				fillColor: AppColors.surface,
				contentPadding: const EdgeInsets.symmetric(
				horizontal: 17,
				vertical: 16,
				),
				hintStyle: GoogleFonts.nunitoSans(
				fontSize: 15,
				color: AppColors.lightMoon.withValues(alpha: 0.32),
				),
				enabledBorder: _inputBorder(
				AppColors.lightMoon.withValues(alpha: 0.10),
				),
				focusedBorder: _inputBorder(AppColors.lavender, 1.4),
				errorBorder: _inputBorder(AppColors.error),
				focusedErrorBorder: _inputBorder(AppColors.error, 1.4),
				errorStyle: GoogleFonts.nunitoSans(
				fontSize: 12,
				color: AppColors.error,
				),
			),
		);
	}

	/// Las dos tipografías: Nunito Sans para todo, Cormorant para los titulares.
	static TextTheme _buildTextTheme(TextTheme base) {
		// 1) Todo el texto pasa a Nunito Sans.
		final sans = GoogleFonts.nunitoSansTextTheme(base);

		// 2) Y encima sobrescribimos los estilos concretos que nos interesan.
		return sans.copyWith(
		// Titular grande: «¿Qué soñaste anoche?»
		displayLarge: GoogleFonts.cormorantGaramond(
			fontSize: 44,
			fontWeight: FontWeight.w500,
			height: 1.15,
			color: AppColors.lightMoon,
		),

		// Titular de pantalla: «Diario de sueños», «Explora»
		headlineMedium: GoogleFonts.cormorantGaramond(
			fontSize: 30,
			fontWeight: FontWeight.w500,
			color: AppColors.lightMoon,
		),

		// Títulos de sección y de tarjeta.
		titleMedium: GoogleFonts.nunitoSans(
			fontSize: 17,
			fontWeight: FontWeight.w700,
			color: AppColors.lightMoon,
		),

		// Texto normal.
		bodyMedium: GoogleFonts.nunitoSans(
			fontSize: 15,
			height: 1.5,
			color: AppColors.lightMoon.withValues(alpha: 0.80),
		),

		// La marca: MYSHADOW en mayúsculas espaciadas.
		labelLarge: GoogleFonts.nunitoSans(
			fontSize: 12,
			fontWeight: FontWeight.w600,
			letterSpacing: 2.4,
			color: AppColors.lightMoon,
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
