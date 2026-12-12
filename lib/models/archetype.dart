/// Un arquetipo de Jung.
class Archetype {
  const Archetype({
    required this.name,
    required this.tagline,
    required this.description,
    this.imagePath,
	this.bannerPath,
  });

  final String name;

  /// Frase corta bajo el nombre en el carrusel: "Lo negado de ti".
  final String tagline;

  /// Frase larga de la tarjeta destacada.
  final String description;

  /// Ruta de la ilustración. Null mientras no tengamos la imagen.
  final String? imagePath;

  /// Versión apaisada, para la tarjeta destacada. Solo la tiene el arquetipo de la semana.
  final String? bannerPath;
}

/// Una de las cuatro etapas del viaje de individuación.
class IndividuationStage {
  const IndividuationStage({
    required this.numeral,
    required this.name,
    required this.description,
  });

  /// "I", "II", "III" o "IV".
  final String numeral;
  final String name;
  final String description;
}
