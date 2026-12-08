import '../models/profile_stats.dart';
import '../theme/app_colors.dart';

const IndividuationProgress currentStage = IndividuationProgress(
  numeral: 'II',
  stageName: 'El encuentro con la Sombra',
  percent: 47,
);

const String lunaReading =
    'Durante estos meses la Persona ha pesado: llegar tarde, ser observada. '
    'Poco a poco el foco se desplaza hacia dentro, hacia casas y agua. Es el '
    'movimiento clásico de dejar la máscara para empezar a mirar la Sombra.';

const List<ArchetypeScore> archetypeScores = [
  ArchetypeScore(name: 'La Sombra', score: 71, color: AppColors.lavender),
  ArchetypeScore(
    name: 'Ánima / Ánimus',
    score: 55,
    color: AppColors.dataRubedo,
  ),
  ArchetypeScore(
    name: 'El Sí-mismo',
    score: 39,
    color: AppColors.dataVerdigris,
  ),
  ArchetypeScore(name: 'La Persona', score: 60, color: AppColors.dataOchre),
  ArchetypeScore(
    name: 'El Embaucador',
    score: 28,
    color: AppColors.dataLapis,
  ),
];

const List<EmotionSlice> emotionSlices = [
  EmotionSlice(name: 'Inquietud', percent: 30, color: AppColors.dataOchre),
  EmotionSlice(name: 'Asombro', percent: 27, color: AppColors.dataVerdigris),
  EmotionSlice(name: 'Nostalgia', percent: 19, color: AppColors.dataLapis),
  EmotionSlice(name: 'Calma', percent: 15, color: AppColors.lavender),
  EmotionSlice(name: 'Enfado', percent: 9, color: AppColors.dataRubedo),
];

const List<RecurringSymbol> recurringSymbols = [
  RecurringSymbol(
    name: 'Casa',
    meaning: 'La psique; habitaciones por explorar',
    count: 15,
  ),
  RecurringSymbol(
    name: 'Agua',
    meaning: 'Emoción que se acerca sin amenaza',
    count: 13,
  ),
  RecurringSymbol(
    name: 'Llegar tarde',
    meaning: 'Presión de la Persona social',
    count: 9,
  ),
  RecurringSymbol(
    name: 'Viaje · tren',
    meaning: 'Transición vital en curso',
    count: 8,
  ),
  RecurringSymbol(
    name: 'Perros',
    meaning: 'Instinto leal, a veces travieso',
    count: 6,
  ),
];

const List<PsychologicalFunction> psychologicalFunctions = [
  PsychologicalFunction(
    name: 'Pensamiento',
    score: 66,
    description: 'Ordenas la experiencia con lógica',
  ),
  PsychologicalFunction(
    name: 'Sentimiento',
    score: 45,
    description: 'Valoras según lo que importa',
  ),
  PsychologicalFunction(
    name: 'Sensación',
    score: 44,
    description: 'Atención a lo concreto y presente',
  ),
  PsychologicalFunction(
    name: 'Intuición',
    score: 79,
    description: 'Dominante · captas posibilidades y sentidos ocultos',
    isDominant: true,
  ),
];