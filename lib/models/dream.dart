/// Un sueño registrado en el diario.
class Dream {
  const Dream({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    this.tags = const [],
    this.interpretation,
  });

  /// Identificador único. Texto y no número: los servidores
  /// suelen usar UUID ("a3f1-..."), no contadores.
  final String id;

  final String title;

  /// El relato completo del sueño.
  final String body;

  final DateTime createdAt;

  /// Etiquetas para filtrar en el Diario: "Agua", "Casa"...
  final List<String> tags;

  /// La lectura de la IA. Es nullable: un sueño guardado
  /// sin analizar todavía no tiene interpretación.
  final String? interpretation;

  /// ¿Ya se ha analizado este sueño?
  bool get isAnalyzed => interpretation != null;

  /// Devuelve una copia cambiando solo lo que le pases.
  Dream copyWith({
    String? title,
    String? body,
    List<String>? tags,
    String? interpretation,
  }) {
    return Dream(
      id: id,
      title: title ?? this.title,
      body: body ?? this.body,
      createdAt: createdAt,
      tags: tags ?? this.tags,
      interpretation: interpretation ?? this.interpretation,
    );
  }

  /// Crea un sueño nuevo a partir del texto escrito en Inicio.
  /// El título son las primeras palabras del relato.
  factory Dream.draft(String text, {String? interpretation}) {
    final clean = text.trim().replaceAll(RegExp(r'\s+'), ' ');
    final words = clean.split(' ');
    final title = words.length <= 6 ? clean : '${words.take(6).join(' ')}…';

    return Dream(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      body: text.trim(),
      createdAt: DateTime.now(),
      interpretation: interpretation,
    );
  }
}
