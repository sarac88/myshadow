import 'package:flutter/material.dart';

/// La etapa del proceso de individuación en la que está el usuario.
class IndividuationProgress {
	const IndividuationProgress({
		required this.numeral,
		required this.stageName,
		required this.percent,
	});

	final String numeral;
	final String stageName;

	/// De 0 a 100.
	final int percent;
}

/// Un arquetipo con su puntuación, para las barras del Perfil.
class ArchetypeScore {
	const ArchetypeScore({
		required this.name,
		required this.score,
		required this.color,
	});

	final String name;

	/// Sobre 100.
	final int score;

	final Color color;
}