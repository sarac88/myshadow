import 'package:cloud_firestore/cloud_firestore.dart';

import '../data/mock_dreams.dart';
import '../models/dream.dart';

/// Mientras no haya registro de verdad (paso 13), todos los sueños
/// cuelgan de este usuario inventado. Al llegar el 13 se sustituye
/// esta constante por el uid real y no hay que mover ni un dato.
const String kFakeUserId = 'usuaria-de-prueba';

/// Todo lo que la app sabe hacer con los sueños guardados.
class DreamsService {
  	DreamsService._internal();

	static final DreamsService _instance = DreamsService._internal();

	static DreamsService get instance => _instance;

	/// La carpeta de sueños de esta usuaria.
	CollectionReference<Map<String, dynamic>> get _collection =>
		FirebaseFirestore.instance
			.collection('users')
			.doc(kFakeUserId)
			.collection('dreams');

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

	Future<void> addDream(Dream dream) => _collection.add(dream.toMap());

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