import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart';

/// El dictado por voz.
///
/// Envuelve el paquete para que la pantalla no tenga que saber nada de
/// él: solo preparar, empezar y parar.
class DictationService {
	DictationService._internal();

	static final DictationService _instance = DictationService._internal();

	static DictationService get instance => _instance;

	final SpeechToText _speech = SpeechToText();

	bool _ready = false;

	/// Lo llama el motor cuando deja de escuchar por su cuenta: por
	/// silencio, por agotarse el tiempo o por error. La pantalla lo
	/// rellena para poder apagar el botón cuando eso pase.
	VoidCallback? onStopped;

	bool get isListening => _speech.isListening;

	/// Pide permiso y prepara el motor. Devuelve false si no hay manera:
	/// permiso denegado, o un aparato sin reconocimiento de voz.
	///
	/// Solo hace el trabajo la primera vez; después devuelve lo que salió.
	Future<bool> prepare() async {
		if (_ready) return true;

		_ready = await _speech.initialize(
			// En depuración, el motor cuenta en la consola lo que hace.
			debugLogging: kDebugMode,
			onStatus: (status) {
				debugPrint('Dictado · estado: $status');
				if (status == 'done' || status == 'notListening') {
					onStopped?.call();
				}
			},
			onError: (error) {
				// Los fallos al escuchar también llegan aquí, no solo los
				// de arranque. Sin esto se pierden en silencio.
				debugPrint('Dictado · error: ${error.errorMsg}');
				onStopped?.call();
			},
		);

		if (!_ready) {
			debugPrint('Dictado · no disponible: ${_speech.lastError?.errorMsg}');
		}

		return _ready;
	}

	/// Empieza a escuchar.
	///
	/// onWords se llama muchas veces, no una. Y cada vez llega la frase
	/// entera desde el principio, no solo lo último que has dicho.
	Future<void> start(ValueChanged<String> onWords) {
		return _speech.listen(
			onResult: (result) => onWords(result.recognizedWords),
			listenOptions: SpeechListenOptions(
				localeId: 'es_ES',
				partialResults: true,
				cancelOnError: true,
				autoPunctuation: true,
				listenMode: ListenMode.dictation,
				// Un sueño se cuenta a trompicones. Con el valor de fábrica
				// cortaría en cuanto te pararas a recordar.
				pauseFor: const Duration(seconds: 5),
				listenFor: const Duration(minutes: 5),
			),
		);
	}

	Future<void> stop() => _speech.stop();
}
