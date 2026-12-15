import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../data/mock_dreams.dart';
import '../models/dream.dart';
import 'auth_service.dart';


/// Todo lo que la app sabe hacer con los sueños guardados.
class DreamsService {
  	DreamsService._internal();

	static final DreamsService _instance = DreamsService._internal();

	static DreamsService get instance => _instance;


	/// La carpeta de sueños de quien ha iniciado sesión.
	CollectionReference<Map<String, dynamic>> get _collection {
		final uid = AuthService.instance.uid;

		// No debería pasar: a estas alturas el portero ya ha dejado entrar
		// a alguien. Pero si pasa, mejor un error que lo diga a una
		// colección llamada "null" llena de sueños de nadie.
		if (uid == null) {
			throw StateError('No hay sesión iniciada.');
		}

		return FirebaseFirestore.instance
			.collection('users')
			.doc(uid)
			.collection('dreams');
	}

	/// Los sueños, del más reciente al más antiguo.
	///
	/// Devuelve un Stream y no un Future: no es "dame los sueños" sino
	/// "avísame siempre que cambien". Guardas uno y la lista se entera sola.
	Stream<List<Dream>> watchDreams() {
		return _collection
			.orderBy('createdAt', descending: true)
			.snapshots()
			.map(
			(snapshot) => [
				for (final doc in snapshot.docs) Dream.fromMap(doc.id, doc.data()),
			],
			);
	}

	/// Guarda el sueño y devuelve su id al momento, sin esperar a la red.
	///
	/// doc() inventa el id en el propio móvil. El Future de set(), en
	/// cambio, no termina hasta que contesta el servidor: si lo
	/// esperáramos, sin conexión nos quedaríamos aquí parados. El sueño ya
	/// está en la copia local, y Firestore lo subirá cuando pueda.
	String addDream(Dream dream) {
		final doc = _collection.doc();

		doc.set(dream.toMap()).catchError((Object error) {
			debugPrint('No se pudo guardar el sueño: $error');
		});

		return doc.id;
	}

	Future<void> updateTags(String id, List<String> tags) {
		return _collection.doc(id).update({'tags': tags});
	}

	/// Cambia el título y el relato de un sueño que ya existe.
	Future<void> updateStory(
		String id, {
		required String title,
		required String body,
	}) {
		return _collection.doc(id).update({'title': title, 'body': body});
	}

	Future<void> deleteDream(String id) => _collection.doc(id).delete();

	Future<void> restoreDream(Dream dream) {
		return _collection.doc(dream.id).set(dream.toMap());
	}

	/// Mete los sueños de ejemplo en la base. Para llamarla UNA vez
	/// mientras desarrollamos; luego se borra.
	Future<void> seedWithMockDreams() async {
		final batch = FirebaseFirestore.instance.batch();

		for (final dream in mockDreams) {
		batch.set(_collection.doc(), dream.toMap());
		}

		// Un batch viaja de una vez: o entran los cinco o no entra ninguno.
		await batch.commit();
	}
}