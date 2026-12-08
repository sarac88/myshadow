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

/// Una porción del anillo de clima emocional.
class EmotionSlice {
  const EmotionSlice({
    required this.name,
    required this.percent,
    required this.color,
  });

  final String name;

  /// De 0 a 100. La suma de todas las porciones debe dar 100.
  final int percent;

  final Color color;
}

/// Un símbolo que se repite en los sueños.
class RecurringSymbol {
  const RecurringSymbol({
    required this.name,
    required this.meaning,
    required this.count,
  });

  final String name;
  final String meaning;

  /// Cuántas veces ha aparecido.
  final int count;
}

/// Una de las cuatro funciones de la tipología de Jung.
class PsychologicalFunction {
  const PsychologicalFunction({
    required this.name,
    required this.score,
    required this.description,
    this.isDominant = false,
  });

  final String name;

  /// Sobre 100.
  final int score;

  final String description;

  /// La función dominante se dibuja destacada.
  final bool isDominant;
}