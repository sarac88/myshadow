import 'package:flutter/material.dart';

import '../data/explore_content.dart';
import '../models/archetype.dart';
import '../theme/app_colors.dart';
import '../utils/layout.dart';
import '../widgets/pill_chip.dart';
import '../widgets/screen_header.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  /// 0 Arquetipos · 1 Símbolos · 2 Prácticas.
  int _category = 0;

  static const List<String> _categories = [
    'Arquetipos',
    'Símbolos',
    'Prácticas',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: EdgeInsets.only(bottom: navBarSpace(context) + 18),
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(26, 8, 26, 0),
            child: ScreenHeader(
              title: 'Explora',
              subtitle: 'El lenguaje del inconsciente',
            ),
          ),
          const SizedBox(height: 24),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 26),
            child: _QuoteCard(),
          ),
          const SizedBox(height: 28),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: _WeeklyArchetypeCard(archetype: mockArchetypes.first),
          ),
          const SizedBox(height: 24),

          // Los chips van fuera del Padding: necesitan todo el ancho
          // para poder desplazarse hasta el borde.
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 26),
              children: [
                for (var i = 0; i < _categories.length; i++)
                  PillChip(
                    label: _categories[i],
                    isActive: _category == i,
                    onTap: () => setState(() => _category = i),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          if (_category == 0) ...[
            const _SectionTitle(
              title: 'Arquetipos',
              hint: 'Figuras que habitan tus sueños',
            ),
            const SizedBox(height: 16),
            const _ArchetypeCarousel(),
            const SizedBox(height: 36),
            const _JourneySection(),
          ] else
            const _ComingSoon(),
        ],
      ),
    );
  }
}

/// La cita de Jung, con borde discontinuo.
class _QuoteCard extends StatelessWidget {
  const _QuoteCard();

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return CustomPaint(
      painter: _DashedBorderPainter(),
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '«$jungQuote»',
              style: styles.headlineMedium?.copyWith(
                fontSize: 21,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              '— $jungQuoteAuthor',
              style: styles.bodyMedium?.copyWith(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

/// Dibuja un rectángulo redondeado con el borde a trazos.
class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.lightMoon.withValues(alpha: 0.28)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(24)),
      );

    // Recorremos el contorno pintando 7 px de cada 14.
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + 7), paint);
        distance += 14;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// La tarjeta grande del arquetipo de la semana.
class _WeeklyArchetypeCard extends StatelessWidget {
  const _WeeklyArchetypeCard({required this.archetype});

  final Archetype archetype;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        color: AppColors.surface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ArchetypeImage(path: archetype.imagePath, height: 150),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ARQUETIPO DE LA SEMANA',
                    style: styles.labelLarge?.copyWith(
                      fontSize: 11,
                      color: AppColors.lavender,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(archetype.name, style: styles.headlineMedium),
                  const SizedBox(height: 10),
                  Text(
                    archetype.description,
                    style: styles.bodyMedium?.copyWith(
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// La ilustración. Si todavía no existe el archivo, pinta un degradado.
class _ArchetypeImage extends StatelessWidget {
  const _ArchetypeImage({required this.path, required this.height});

  final String? path;
  final double height;

  @override
  Widget build(BuildContext context) {
    final imagePath = path;

    if (imagePath == null) return _placeholder();

    return Image.asset(
      imagePath,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      // Si falta el archivo, no reventamos: enseñamos el degradado.
      errorBuilder: (_, _, _) => _placeholder(),
    );
  }

  Widget _placeholder() {
    return Container(
      height: height,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.indigo, AppColors.violet],
        ),
      ),
      child: const Icon(
        Icons.image_outlined,
        size: 28,
        color: AppColors.lightMoon,
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.hint});

  final String title;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final hintText = hint;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 26),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: styles.titleMedium?.copyWith(fontSize: 18),
            ),
          ),
          if (hintText != null)
            Text(hintText, style: styles.bodyMedium?.copyWith(fontSize: 13)),
        ],
      ),
    );
  }
}

class _ArchetypeCarousel extends StatelessWidget {
  const _ArchetypeCarousel();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 270,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 25),
        itemCount: mockArchetypes.length,
        itemBuilder: (context, index) {
          return _ArchetypeCard(archetype: mockArchetypes[index]);
        },
      ),
    );
  }
}

class _ArchetypeCard extends StatelessWidget {
  const _ArchetypeCard({required this.archetype});

  final Archetype archetype;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: SizedBox(
        width: 150,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: _ArchetypeImage(path: archetype.imagePath, height: 160),
            ),
            const SizedBox(height: 12),
            Text(
              archetype.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: styles.headlineMedium?.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 2),
            Text(
              archetype.tagline,
              style: styles.bodyMedium?.copyWith(fontSize: 12.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _JourneySection extends StatelessWidget {
  const _JourneySection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle(title: 'El viaje de individuación'),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 2),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                for (final stage in individuationStages)
                  _StageRow(stage: stage),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StageRow extends StatelessWidget {
  const _StageRow({required this.stage});

  final IndividuationStage stage;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.violet.withValues(alpha: 0.25),
            ),
            child: Text(
              stage.numeral,
              style: styles.headlineMedium?.copyWith(
                fontSize: 14,
                color: AppColors.lavender,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stage.name,
                  style: styles.titleMedium?.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  stage.description,
                  style: styles.bodyMedium?.copyWith(fontSize: 13, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ComingSoon extends StatelessWidget {
  const _ComingSoon();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 50, 26, 50),
      child: Center(
        child: Text('Pronto.', style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}
