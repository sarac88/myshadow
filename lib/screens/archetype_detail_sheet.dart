import 'package:flutter/material.dart';

import '../models/archetype.dart';
import '../models/dream.dart';
import '../theme/app_palette.dart';
import '../utils/dates.dart';
import '../utils/tags.dart';
import '../widgets/sheet_close_button.dart';
import 'dream_detail_sheet.dart';

/// Abre el detalle de un arquetipo como hoja modal.
/// Los sueños se pasan enteros: la hoja busca dentro los que le tocan.
Future<void> showArchetypeDetail(
  BuildContext context,
  Archetype archetype,
  List<Dream> dreams,
) {
  return showModalBottomSheet<void>(
    context: context,
    // Sin esto, la hoja no puede pasar de media pantalla.
    isScrollControlled: true,
    // Transparente porque el fondo lo pinta nuestro Container.
    backgroundColor: Colors.transparent,
    builder: (_) => ArchetypeDetailSheet(archetype: archetype, dreams: dreams),
  );
}

class ArchetypeDetailSheet extends StatelessWidget {
  const ArchetypeDetailSheet({
    super.key,
    required this.archetype,
    required this.dreams,
  });

  final Archetype archetype;
  final List<Dream> dreams;

  /// Los sueños que llevan alguna de las etiquetas del arquetipo, en
  /// el mismo orden que el diario: del más reciente al más antiguo.
  List<Dream> get _relatedDreams {
    return [
      for (final dream in dreams)
        if (archetype.relatedTags.any((tag) => containsTag(dream.tags, tag)))
          dream,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    final whatItIs = archetype.whatItIs;
    final howItAppears = archetype.howItAppears;
    final related = _relatedDreams;

    return Container(
      height: MediaQuery.sizeOf(context).height * 0.93,
      // El Container recorta y pinta el fondo: así la ilustración de
      // arriba se queda dentro de las esquinas redondeadas.
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: palette.background,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Illustration(archetype: archetype),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(26, 26, 26, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ARQUETIPO',
                          style: styles.labelLarge?.copyWith(
                            fontSize: 11,
                            color: palette.accent,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(archetype.name, style: styles.headlineMedium),
                        const SizedBox(height: 8),
                        Text(
                          archetype.description,
                          style: styles.bodyMedium?.copyWith(
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),

                        if (whatItIs != null) ...[
                          const SizedBox(height: 30),
                          _Section(title: 'Qué es', text: whatItIs),
                        ],

                        if (howItAppears != null) ...[
                          const SizedBox(height: 30),
                          _Section(
                            title: 'Cómo aparece en los sueños',
                            text: howItAppears,
                          ),
                        ],

                        if (related.isNotEmpty) ...[
                          const SizedBox(height: 30),
                          _RelatedDreams(dreams: related),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const SheetCloseButton(),
          const SizedBox(height: 22),
        ],
      ),
    );
  }
}

/// La ilustración apaisada que abre la hoja.
class _Illustration extends StatelessWidget {
  const _Illustration({required this.archetype});

  final Archetype archetype;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final path = archetype.bannerPath ?? archetype.imagePath;

    if (path == null) {
      return Container(
        height: 230,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [palette.backgroundTop, palette.accentDeep],
          ),
        ),
      );
    }

    return Image.asset(
      path,
      height: 230,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}

/// Un bloque de texto con su título: "Qué es", "Cómo aparece"...
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: styles.titleMedium?.copyWith(fontSize: 16)),
        const SizedBox(height: 12),
        Text(
          text,
          style: styles.bodyMedium?.copyWith(
            fontSize: 15,
            height: 1.6,
            color: AppPalette.of(context).onSurface,
          ),
        ),
      ],
    );
  }
}

/// "En tus sueños": las noches del diario donde asoma este arquetipo.
class _RelatedDreams extends StatelessWidget {
  const _RelatedDreams({required this.dreams});

  final List<Dream> dreams;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'En tus sueños',
                style: styles.titleMedium?.copyWith(fontSize: 16),
              ),
            ),
            Text(
              '${dreams.length} ${dreams.length == 1 ? 'noche' : 'noches'}',
              style: styles.bodyMedium?.copyWith(
                fontSize: 12.5,
                color: palette.onSurfaceMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        for (final dream in dreams) _RelatedDreamRow(dream: dream),
      ],
    );
  }
}

class _RelatedDreamRow extends StatelessWidget {
  const _RelatedDreamRow({required this.dream});

  final Dream dream;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        // Guardamos el Navigator antes de cerrar: en cuanto se hace pop()
        // el context de esta fila deja de servir para abrir nada.
        final navigator = Navigator.of(context);
        navigator.pop();
        showDreamDetail(navigator.context, dream);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: palette.border)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dream.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: styles.titleMedium?.copyWith(fontSize: 15),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    formatLongDate(dream.createdAt),
                    style: styles.bodyMedium?.copyWith(fontSize: 12.5),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Icon(
              Icons.arrow_outward_rounded,
              size: 16,
              color: palette.accent,
            ),
          ],
        ),
      ),
    );
  }
}
