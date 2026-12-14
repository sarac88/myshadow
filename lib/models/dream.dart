import 'package:cloud_firestore/cloud_firestore.dart';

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
		String? id,
		String? title,
		String? body,
		List<String>? tags,
		String? interpretation,
	}) {
		return Dream(
		id: id ?? this.id,
		title: title ?? this.title,
		body: body ?? this.body,
		createdAt: createdAt,
		tags: tags ?? this.tags,
		interpretation: interpretation ?? this.interpretation,
		);
	}

    /// Convierte el sueño al mapa que entiende Firestore.
	/// El id no va dentro: es la llave del documento, no un campo suyo.
	Map<String, dynamic> toMap() {
		return {
		'title': title,
		'body': body,
		'createdAt': Timestamp.fromDate(createdAt),
		'tags': tags,
		'interpretation': interpretation,
		};
	}

	/// Reconstruye un sueño desde un documento de Firestore.
	/// El id llega aparte, por lo mismo.
	factory Dream.fromMap(String id, Map<String, dynamic> data) {
		return Dream(
		id: id,
		title: data['title'] as String? ?? '',
		body: data['body'] as String? ?? '',
		createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
		tags: List<String>.from(data['tags'] as List? ?? const []),
		interpretation: data['interpretation'] as String?,
		);
	}

	/// Crea un sueño nuevo a partir del texto escrito en Inicio.
	/// El título son las primeras palabras del relato.
	factory Dream.draft(
		String text, {
		List<String> tags = const [],
		String? interpretation,
	}) {
		final clean = text.trim().replaceAll(RegExp(r'\s+'), ' ');
		final words = clean.split(' ');
		final title = words.length <= 6 ? clean : '${words.take(6).join(' ')}…';

		return Dream(
		id: '',
		title: title,
		body: text.trim(),
		tags: tags,
		createdAt: DateTime.now(),
		interpretation: interpretation,
		);
	}
}
