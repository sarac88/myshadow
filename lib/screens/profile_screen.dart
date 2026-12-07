import 'package:flutter/material.dart';

import '../data/profile_content.dart';
import '../models/dream.dart';
import '../models/profile_stats.dart';
import '../theme/app_colors.dart';
import '../utils/layout.dart';
import '../widgets/section_title.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.dreams});

  /// La misma lista que ve el Diario: así el contador es real.
  final List<Dream> dreams;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: EdgeInsets.only(bottom: navBarSpace(context) + 16),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              kScreenMargin,
              8,
              kScreenMargin,
              0,
            ),
            child: _ProfileHeader(name: 'Sara', dreamCount: dreams.length),
          ),
          const SizedBox(height: 28),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: kScreenMargin),
            child: _StageCard(progress: currentStage),
          ),
          const SizedBox(height: 32),

          const SectionTitle(title: 'La lectura de Luna'),
          const SizedBox(height: 14),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: kScreenMargin),
            child: _LunaReadingCard(),
          ),
          const SizedBox(height: 32),

          const SectionTitle(
            title: 'Arquetipos presentes',
            hint: 'Toca para saber más',
          ),
          const SizedBox(height: 14),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: kScreenMargin),
            child: _ArchetypeScores(),
          ),

          // Paso 9b: clima emocional, símbolos y funciones psicológicas.
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.name, required this.dreamCount});

  final String name;
  final int dreamCount;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TU PERFIL ONÍRICO',
                style: styles.labelLarge?.copyWith(
                  fontSize: 11,
                  color: AppColors.lavender,
                ),
              ),
              const SizedBox(height: 8),
              Text(name, style: styles.displayLarge?.copyWith(fontSize: 40)),
              const SizedBox(height: 6),
              Text(
                '$dreamCount ${dreamCount == 1 ? 'sueño' : 'sueños'} '
                'registrados',
                style: styles.bodyMedium?.copyWith(fontSize: 13),
              ),
            ],
          ),
        ),
        const _SettingsButton(),
      ],
    );
  }
}

class _SettingsButton extends StatelessWidget {
  const _SettingsButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {}, // Más adelante: ajustes de la cuenta.
      child: Container(
        width: 50,
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.violet.withValues(alpha: 0.28),
        ),
        child: const Icon(
          Icons.settings_outlined,
          size: 22,
          color: AppColors.lightMoon,
        ),
      ),
    );
  }
}

/// La tarjeta con la etapa actual del viaje de individuación.
class _StageCard extends StatelessWidget {
  const _StageCard({required this.progress});

  final IndividuationProgress progress;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () {}, // Más adelante: pantalla de detalle de la etapa.
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 58,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.violet.withValues(alpha: 0.22),
              ),
              child: Text(
                progress.numeral,
                style: styles.headlineMedium?.copyWith(
                  fontSize: 22,
                  color: AppColors.lavender,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'INDIVIDUACIÓN',
                          style: styles.labelLarge?.copyWith(
                            fontSize: 11,
                            color: AppColors.lavender,
                          ),
                        ),
                      ),
                      Text(
                        '${progress.percent}%',
                        style: styles.titleMedium?.copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    progress.stageName,
                    style: styles.headlineMedium?.copyWith(fontSize: 20),
                  ),
                  const SizedBox(height: 14),
                  ProgressBar(
                    value: progress.percent / 100,
                    color: AppColors.lavender,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.lightMoon.withValues(alpha: 0.4),
            ),
          ],
        ),
      ),
    );
  }
}

/// Barra de progreso fina y redondeada.
class ProgressBar extends StatelessWidget {
  const ProgressBar({super.key, required this.value, required this.color});

  /// De 0.0 a 1.0.
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 6,
        backgroundColor: AppColors.lightMoon.withValues(alpha: 0.12),
        // El color se pide como animación; esta nunca se mueve.
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}

class _LunaReadingCard extends StatelessWidget {
  const _LunaReadingCard();

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lunaReading,
            style: styles.headlineMedium?.copyWith(
              fontSize: 17,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Basado en tus sueños recurrentes · no es un diagnóstico',
            style: styles.bodyMedium?.copyWith(
              fontSize: 11.5,
              color: AppColors.lightMoon.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}

/// Las cinco barras de arquetipos.
class _ArchetypeScores extends StatelessWidget {
  const _ArchetypeScores();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 6),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          for (final item in archetypeScores) _ScoreRow(item: item),
        ],
      ),
    );
  }
}

class _ScoreRow extends StatelessWidget {
  const _ScoreRow({required this.item});

  final ArchetypeScore item;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.name,
                  style: styles.titleMedium?.copyWith(fontSize: 15),
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${item.score}',
                      style: styles.titleMedium?.copyWith(fontSize: 15),
                    ),
                    TextSpan(
                      text: '/100',
                      style: styles.bodyMedium?.copyWith(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ProgressBar(value: item.score / 100, color: item.color),
        ],
      ),
    );
  }
}