import 'package:cloud_firestore/cloud_firestore.dart';

class Dream {
	const Dream({
		required this.id,
		required this.title,
		required this.body,
		required this.createdAt,
		this.tags = const [],
		this.interpretation,
	});

	final String id;

	final String title;

	final String body;

	final DateTime createdAt;

	final List<String> tags;

	final String? interpretation;

	bool get isAnalyzed => interpretation != null;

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

	Map<String, dynamic> toMap() {
		return {
		'title': title,
		'body': body,
		'createdAt': Timestamp.fromDate(createdAt),
		'tags': tags,
		'interpretation': interpretation,
		};
	}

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
