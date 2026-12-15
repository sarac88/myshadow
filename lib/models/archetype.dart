/// Un arquetipo de Jung.
class Archetype {
  const Archetype({
    required this.name,
    required this.tagline,
    required this.description,
    this.imagePath,
	this.bannerPath,
    this.whatItIs,
    this.howItAppears,
    this.relatedTags = const [],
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

  /// Qué es este arquetipo. Null mientras no tengamos el texto escrito.
  final String? whatItIs;

  /// Cómo suele asomar en los sueños.
  final String? howItAppears;

  /// Las etiquetas que delatan a este arquetipo. Un sueño que lleve
  /// alguna de ellas sale en «En tus sueños».
  ///
  /// Etiquetas y no ids: los ids son distintos en cada cuenta, así que
  /// desde aquí no hay forma de saberlos.
  final List<String> relatedTags;

  /// ¿Tiene contenido que enseñar en el modal de detalle?
  bool get hasDetail => whatItIs != null || howItAppears != null;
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
