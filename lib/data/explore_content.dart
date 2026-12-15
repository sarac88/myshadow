import '../models/archetype.dart';

const String jungQuote =
    'El sueño es una pequeña puerta escondida en el '
    'santuario más íntimo y profundo del alma.';

const String jungQuoteAuthor = 'C. G. Jung';

//   imagePath: 'assets/images/arquetipo_sombra.jpg',
const List<Archetype> mockArchetypes = [
	Archetype(
		name: 'La Sombra',
		tagline: 'Lo negado de ti',
		description: 'Lo que no aceptas de ti de día suele visitarte de noche.',
		imagePath: 'assets/images/arquetipo_sombra.jpg',
		bannerPath: 'assets/images/arquetipo_sombra_ancho.jpg',
		whatItIs:
			'La Sombra reúne lo que no reconocemos como propio: rasgos, deseos '
			'o emociones que apartamos porque no encajan con la imagen que '
			'tenemos de nosotros. No es mala en sí misma; guarda también '
			'energía y talentos sin desarrollar.',
		howItAppears:
			'Suele presentarse como una figura del mismo sexo que quien sueña: '
			'un perseguidor, un desconocido inquietante o alguien que nos '
			'irrita. Sentir miedo o rechazo ante ella es una pista de que hay '
			'algo que integrar.',
		relatedTags: ['Sombra', 'Perseguidor', 'Desconocido', 'Miedo'],
	),
	Archetype(
		name: 'Ánima y Ánimus',
		tagline: 'Lo contrario en ti',
		description: 'La parte de ti que aprendiste a no mostrar.',
		imagePath: 'assets/images/arquetipo_anima_animus.jpg',
	),
	Archetype(
		name: 'La Persona',
		tagline: 'La máscara social',
		description: 'La cara que enseñas al mundo cuando te observan.',
		imagePath: 'assets/images/arquetipo_persona.jpg',
	),
	Archetype(
		name: 'El Sí-mismo',
		tagline: 'El centro',
		description: 'La totalidad hacia la que tiende todo el proceso.',
		imagePath: 'assets/images/arquetipo_si_mismo.jpg',
	),
	Archetype(
		name: 'El Embaucador',
		tagline: 'El que rompe las reglas',
		description: 'Lo que desordena tus planes para enseñarte otra salida.',
		imagePath: 'assets/images/arquetipo_embaucador.jpg',
	),
	Archetype(
		name: 'El Viejo Sabio',
		tagline: 'La voz que orienta',
		description: 'El consejo que ya sabías y necesitabas oír de fuera.',
		imagePath: 'assets/images/arquetipo_viejo_sabio.jpg',
	),
	Archetype(
		name: 'La Gran Madre',
		tagline: 'Lo que nutre y lo que retiene',
		description: 'El amparo que sostiene y, a veces, el que no deja salir.',
		imagePath: 'assets/images/arquetipo_gran_madre.jpg',
	),
	Archetype(
		name: 'El Niño',
		tagline: 'Lo que está por nacer',
		description: 'La parte nueva de ti que todavía no sabe su nombre.',
		imagePath: 'assets/images/arquetipo_nino.jpg',
	),
];

const List<IndividuationStage> individuationStages = [
	IndividuationStage(
		numeral: 'I',
		name: 'La Persona',
		description: 'Reconocer la máscara con la que te presentas.',
	),
	IndividuationStage(
		numeral: 'II',
		name: 'La Sombra',
		description: 'Encontrarte con lo que habías dejado fuera.',
	),
	IndividuationStage(
		numeral: 'III',
		name: 'Ánima / Ánimus',
		description: 'Dialogar con lo contrario dentro de ti.',
	),
	IndividuationStage(
		numeral: 'IV',
		name: 'El Sí-mismo',
		description: 'Integrar las partes en una totalidad.',
	),
];
