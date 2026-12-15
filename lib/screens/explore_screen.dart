import 'package:flutter/material.dart';
import 'package:my_shadow/widgets/section_title.dart';

import '../data/explore_content.dart';
import '../models/archetype.dart';
import '../models/dream.dart';
import '../theme/app_palette.dart';
import '../utils/layout.dart';
import '../widgets/pill_chip.dart';
import '../widgets/screen_header.dart';
import 'archetype_detail_sheet.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, required this.dreams});

  /// La misma lista que ve el Diario. El detalle del arquetipo la
  /// necesita para enseñar en qué noches aparece.
  final List<Dream> dreams;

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
    final weekly = mockArchetypes.first;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: EdgeInsets.only(bottom: navBarSpace(context)),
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
            child: _WeeklyArchetypeCard(
              archetype: weekly,
              onTap: weekly.hasDetail
                  ? () => showArchetypeDetail(context, weekly, widget.dreams)
                  : null,
            ),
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
            const SectionTitle(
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
      painter: _DashedBorderPainter(color: AppPalette.of(context).border),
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
  const _DashedBorderPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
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
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// La tarjeta grande del arquetipo de la semana.
class _WeeklyArchetypeCard extends StatelessWidget {
  const _WeeklyArchetypeCard({required this.archetype, this.onTap});

  final Archetype archetype;

  /// Null mientras el arquetipo no tenga detalle que enseñar: así la
  /// tarjeta no se deja tocar para no abrir una hoja vacía.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          color: palette.cardSurface,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ArchetypeImage(path: archetype.bannerPath, height: 150),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ARQUETIPO DE LA SEMANA',
                      style: styles.labelLarge?.copyWith(
                        fontSize: 11,
                        color: palette.accent,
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

    if (imagePath == null) return _placeholder(context);

    return Image.asset(
      imagePath,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      // Si falta el archivo, no reventamos: enseñamos el degradado.
      errorBuilder: (_, _, _) => _placeholder(context),
    );
  }

  Widget _placeholder(BuildContext context) {
    final palette = AppPalette.of(context);

    return Container(
      height: height,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [palette.backgroundTop, palette.accentDeep],
        ),
      ),
      child: Icon(
        Icons.image_outlined,
        size: 28,
        color: palette.onSurfaceMuted,
      ),
    );
  }
}

class _ArchetypeCarousel extends StatelessWidget {
  const _ArchetypeCarousel();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // 195 de ilustración + 12 de hueco + nombre y lema. El nombre más
      // largo («Ánima y Ánimus») ocupa dos líneas: ahí llega a unos 281.
      height: 290,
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
    final palette = AppPalette.of(context);

    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: SizedBox(
        width: 150,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // El Container hace las dos cosas: redondea y dibuja el
            // contorno. Por eso ya no hace falta el ClipRRect.
            Container(
              height: 195,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: palette.cardBorder),
              ),
              child: _ArchetypeImage(path: archetype.imagePath, height: 195),
            ),
            const SizedBox(height: 12),
            Text(
              archetype.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: styles.headlineMedium?.copyWith(fontSize: 22),
            ),
            Text(
              archetype.tagline,
              style: styles.bodyMedium?.copyWith(fontSize: 12),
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
        const SectionTitle(title: 'El viaje de individuación'),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 2),
            decoration: BoxDecoration(
              color: AppPalette.of(context).cardSurface,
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
    final palette = AppPalette.of(context);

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
              color: palette.badge,
              border: Border.all(color: palette.cardBorder),
            ),
            child: Text(
              stage.numeral,
              style: styles.headlineMedium?.copyWith(
                fontSize: 14,
                color: palette.onBadge,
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
