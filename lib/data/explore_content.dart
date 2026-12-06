import '../models/archetype.dart';

const String jungQuote =
    'El sueño es una pequeña puerta escondida en el '
    'santuario más íntimo y profundo del alma.';

const String jungQuoteAuthor = 'C. G. Jung';

// Cuando tengas las ilustraciones, añade a cada uno:
//   imagePath: 'assets/images/arquetipo_sombra.jpg',
const List<Archetype> mockArchetypes = [
  Archetype(
    name: 'La Sombra',
    tagline: 'Lo negado de ti',
    description: 'Lo que no aceptas de ti de día suele visitarte de noche.',
  ),
  Archetype(
    name: 'Ánima y Ánimus',
    tagline: 'Lo contrario en ti',
    description: 'La parte de ti que aprendiste a no mostrar.',
  ),
  Archetype(
    name: 'La Persona',
    tagline: 'La máscara social',
    description: 'La cara que enseñas al mundo cuando te observan.',
  ),
  Archetype(
    name: 'El Sí-mismo',
    tagline: 'El centro',
    description: 'La totalidad hacia la que tiende todo el proceso.',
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
