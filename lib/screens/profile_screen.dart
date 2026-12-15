import 'dart:math';

import 'package:flutter/material.dart';
import 'package:my_shadow/widgets/buttons.dart';
import 'package:my_shadow/widgets/progress_bar.dart';
import 'package:my_shadow/widgets/theme_toggle_button.dart';

import '../data/profile_content.dart';
import '../models/dream.dart';
import '../models/profile_stats.dart';
import '../services/auth_service.dart';
import '../theme/app_palette.dart';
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
        padding: EdgeInsets.only(bottom: navBarSpace(context)),
        children: [
			Padding(
				padding: const EdgeInsets.fromLTRB(
				kScreenMargin,
				8,
				kScreenMargin,
				0,
				),
				child: _ProfileHeader(
					name: AuthService.instance.displayName ?? 'Soñadora',
					dreamCount: dreams.length,
				),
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

        	const SizedBox(height: 32),
			const SectionTitle(title: 'Clima emocional'),
			const SizedBox(height: 14),
			const Padding(
				padding: EdgeInsets.symmetric(horizontal: kScreenMargin),
				child: _EmotionalClimate(),
			),
			const SizedBox(height: 32),

			const SectionTitle(title: 'Símbolos recurrentes'),
			const SizedBox(height: 14),
			const Padding(
				padding: EdgeInsets.symmetric(horizontal: kScreenMargin),
				child: _RecurringSymbols(),
			),
			const SizedBox(height: 32),

			const SectionTitle(
				title: 'Funciones psicológicas',
				hint: 'Tipología de Jung',
			),
			const SizedBox(height: 14),
			const Padding(
				padding: EdgeInsets.symmetric(horizontal: kScreenMargin),
				child: _PsychologicalFunctions(),
          	),
			const SizedBox(height: 36),
			const Padding(
				padding: EdgeInsets.symmetric(horizontal: kScreenMargin),
				child: _SignOutButton(),
			),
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
    final palette = AppPalette.of(context);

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
                  color: palette.accent,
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
        const ThemeToggleButton(),
      ],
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
    final palette = AppPalette.of(context);

    return GestureDetector(
      onTap: () {}, // Más adelante: pantalla de detalle de la etapa.
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: palette.cardSurface,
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
                color: palette.badge,
                border: Border.all(color: palette.cardBorder),
              ),
              child: Text(
                progress.numeral,
                style: styles.headlineMedium?.copyWith(
                  fontSize: 22,
                  color: palette.onBadge,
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
                            color: palette.accent,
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
                    color: palette.accent,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Icon(
              Icons.chevron_right_rounded,
              color: palette.onSurfaceMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class _LunaReadingCard extends StatelessWidget {
  const _LunaReadingCard();

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: palette.cardSurface,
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
              color: palette.onSurfaceMuted,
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
        color: AppPalette.of(context).cardSurface,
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

/// La tarjeta del clima emocional: anillo a la izquierda, leyenda a la derecha.
class _EmotionalClimate extends StatelessWidget {
  const _EmotionalClimate();

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);
    final top = emotionSlices.first;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.cardSurface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            height: 140,
            child: CustomPaint(
              painter: _DonutPainter(slices: emotionSlices, strokeWidth: 22),
              // El child se dibuja ENCIMA de lo que pinta el painter.
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      top.name,
                      style: styles.headlineMedium?.copyWith(fontSize: 19),
                    ),
                    Text(
                      'predomina',
                      style: styles.bodyMedium?.copyWith(
                        fontSize: 11.5,
                        color: palette.onSurfaceMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              spacing: 10,
              children: [
                for (final slice in emotionSlices) _LegendRow(slice: slice),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Dibuja el anillo: un arco de color por cada emoción.
class _DonutPainter extends CustomPainter {
	_DonutPainter({required this.slices, required this.strokeWidth});

	final List<EmotionSlice> slices;
	final double strokeWidth;

	/// Hueco en radianes entre un segmento y el siguiente.
	static const double _gap = 0.045;

	@override
	void paint(Canvas canvas, Size size) {
		// El arco se dibuja CENTRADO en el borde del rectángulo, así que hay que
		// meterlo hacia dentro media anchura de trazo para que no se salga.
		final rect = Offset.zero & size;
		final ring = rect.deflate(strokeWidth / 2);

		// -pi/2 = las doce en punto. Sin esto empezaría a las tres.
		double start = -pi / 2 + _gap / 2;

		for (final slice in slices) {
		// Un círculo entero son 2*pi radianes. El 30% son 0.30 * 2 * pi.
		final sweep = slice.percent / 100 * 2 * pi - _gap;

		final paint = Paint()
			..color = slice.color
			..style = PaintingStyle.stroke // solo el borde, no relleno
			..strokeWidth = strokeWidth
			..strokeCap = StrokeCap.butt; // puntas rectas

		canvas.drawArc(ring, start, sweep, false, paint);

		start += sweep + _gap;
		}
	}

	@override
	bool shouldRepaint(covariant _DonutPainter oldDelegate) {
		return oldDelegate.slices != slices ||
			oldDelegate.strokeWidth != strokeWidth;
	}
}

class _LegendRow extends StatelessWidget {
	const _LegendRow({required this.slice});

	final EmotionSlice slice;

	@override
	Widget build(BuildContext context) {
		final styles = Theme.of(context).textTheme;

		return Row(
		children: [
			Container(
			width: 10,
			height: 10,
			decoration: BoxDecoration(
				color: slice.color,
				borderRadius: BorderRadius.circular(3),
			),
			),
			const SizedBox(width: 10),
			Expanded(
			child: Text(
				slice.name,
				style: styles.bodyMedium?.copyWith(
				fontSize: 14,
				color: AppPalette.of(context).onSurface,
				),
			),
			),
			Text('${slice.percent}%', style: styles.bodyMedium?.copyWith(fontSize: 13)),
		],
		);
	}
}

/// La lista numerada de símbolos, con líneas finas entre filas.
class _RecurringSymbols extends StatelessWidget {
  const _RecurringSymbols();

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: palette.cardSurface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          for (var i = 0; i < recurringSymbols.length; i++) ...[
            if (i > 0)
              Divider(height: 1, thickness: 1, color: palette.border),
            _SymbolRow(rank: i + 1, symbol: recurringSymbols[i]),
          ],
        ],
      ),
    );
  }
}

class _SymbolRow extends StatelessWidget {
  const _SymbolRow({required this.rank, required this.symbol});

  final int rank;
  final RecurringSymbol symbol;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: palette.badge,
            ),
            child: Text(
              '$rank',
              style: styles.titleMedium?.copyWith(
                fontSize: 13,
                color: palette.onBadge,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  symbol.name,
                  style: styles.headlineMedium?.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 4),
                Text(
                  symbol.meaning,
                  style: styles.bodyMedium?.copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '×${symbol.count}',
            style: styles.bodyMedium?.copyWith(
              fontSize: 14,
              color: palette.onSurfaceMuted,
            ),
          ),
        ],
      ),
    );
  }
}

/// Cuadrícula 2×2 con las cuatro funciones de Jung.
class _PsychologicalFunctions extends StatelessWidget {
  const _PsychologicalFunctions();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        // De dos en dos: 0-1, luego 2-3.
        for (var i = 0; i < psychologicalFunctions.length; i += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                for (final item in psychologicalFunctions.skip(i).take(2))
                  Expanded(child: _FunctionCard(item: item)),
              ],
            ),
          ),
      ],
    );
  }
}

class _FunctionCard extends StatelessWidget {
  const _FunctionCard({required this.item});

  final PsychologicalFunction item;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);
    final isDominant = item.isDominant;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDominant
              ? palette.highlight.withValues(alpha: 0.7)
              : palette.cardBorder,
        ),
        boxShadow: isDominant
            ? [
                BoxShadow(
                  color: palette.highlight.withValues(alpha: 0.16),
                  blurRadius: 26,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text(
                  item.name,
                  style: styles.titleMedium?.copyWith(
                    fontSize: 15,
                    color: isDominant ? palette.highlight : palette.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${item.score}',
                style: styles.headlineMedium?.copyWith(fontSize: 26),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item.description,
            style: styles.bodyMedium?.copyWith(fontSize: 12.5),
          ),
        ],
      ),
    );
  }
}

/// Cerrar sesión. No navega a ningún sitio: en cuanto Firebase se entera,
/// el portero devuelve sola la pantalla de acceso.
class _SignOutButton extends StatelessWidget {
	const _SignOutButton();

	@override
	Widget build(BuildContext context) {
		return SecondaryButton(
			label: 'Cerrar sesión',
			icon: Icons.logout_rounded,
			onTap: () => _confirm(context),
		);
	}

	Future<void> _confirm(BuildContext context) async {
		final leave = await showDialog<bool>(
			context: context,
			builder: (context) => AlertDialog(
				title: const Text('¿Cerrar sesión?'),
				content: const Text(
					'Tus sueños se quedan guardados. Podrás volver a entrar '
					'con el mismo correo.',
				),
				actions: [
					TextButton(
						onPressed: () => Navigator.of(context).pop(false),
						child: const Text('Cancelar'),
					),
					TextButton(
						onPressed: () => Navigator.of(context).pop(true),
						child: const Text('Cerrar sesión'),
					),
				],
			),
		);

		if (leave ?? false) await AuthService.instance.signOut();
	}
}