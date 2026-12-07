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