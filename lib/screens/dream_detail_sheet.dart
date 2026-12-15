import 'package:flutter/material.dart';

import '../models/dream.dart';
import '../services/dreams_service.dart';
import '../theme/app_palette.dart';
import '../utils/dates.dart';
import '../widgets/buttons.dart';
import '../widgets/sheet_close_button.dart';
import '../widgets/tag_editor.dart';

/// Abre el detalle de un sueño como hoja modal.
/// Se llama desde cualquier sitio: showDreamDetail(context, sueño).
Future<void> showDreamDetail(BuildContext context, Dream dream) {
  return showModalBottomSheet<void>(
    context: context,
    // Sin esto, la hoja no puede pasar de media pantalla.
    isScrollControlled: true,
    // Transparente porque el fondo lo pinta nuestro Container.
    backgroundColor: Colors.transparent,
    builder: (_) => DreamDetailSheet(dream: dream),
  );
}

class DreamDetailSheet extends StatefulWidget {
  const DreamDetailSheet({super.key, required this.dream});

  final Dream dream;

  @override
  State<DreamDetailSheet> createState() => _DreamDetailSheetState();
}

class _DreamDetailSheetState extends State<DreamDetailSheet> {
  /// El sueño que estamos mirando. Empieza siendo el que nos pasaron,
  /// pero al editarlo se queda con la versión nueva: el widget.dream
  /// es una foto del momento en que se abrió la hoja y no se entera.
  late Dream _dream = widget.dream;

  bool _expanded = false;
  bool _editing = false;
  bool _saving = false;

  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _startEditing() {
    _titleController.text = _dream.title;
    _bodyController.text = _dream.body;

    setState(() {
      _editing = true;
      // Al editar se ve el relato entero: recortado no se puede escribir.
      _expanded = true;
    });
  }

  Future<void> _saveEditing() async {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    if (title.isEmpty || body.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('El título y el relato no pueden quedar vacíos')),
        );
      return;
    }

    setState(() => _saving = true);

    try {
      await DreamsService.instance.updateStory(
        _dream.id,
        title: title,
        body: body,
      );
      if (!mounted) return;

      setState(() {
        _dream = _dream.copyWith(title: title, body: body);
        _editing = false;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('No hemos podido guardar los cambios')),
        );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dream = _dream;

    // Guardarlo en una variable local permite a Dart saber que no es nulo.
    final interpretation = dream.interpretation;

    return Container(
      height: MediaQuery.sizeOf(context).height * 0.93,
      decoration: BoxDecoration(
        color: AppPalette.of(context).background,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(26, 26, 26, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_editing)
                    _DreamStoryEditor(
                      titleController: _titleController,
                      bodyController: _bodyController,
                      saving: _saving,
                      onCancel: () => setState(() => _editing = false),
                      onSave: _saveEditing,
                    )
                  else
                    _DreamStoryCard(
                      dream: dream,
                      expanded: _expanded,
                      onExpand: () => setState(() => _expanded = true),
                      onEdit: _startEditing,
                    ),
                  const SizedBox(height: 20),

                  if (interpretation != null)
                    _InterpretationCard(text: interpretation)
                  else
                    const _NotAnalyzedCard(),
                  const SizedBox(height: 20),

                  PrimaryButton(
                    label: 'Visualizar el sueño',
                    icon: Icons.image_outlined,
                    onTap: () {
                      // Paso 12: generar la imagen con IA.
                    },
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

/// Las etiquetas del sueño, editables. Cada cambio se guarda al vuelo:
/// no hay botón de guardar porque no hace falta.
class _DreamTags extends StatefulWidget {
  const _DreamTags({required this.dream});

  final Dream dream;

  @override
  State<_DreamTags> createState() => _DreamTagsState();
}

class _DreamTagsState extends State<_DreamTags> {
  late List<String> _tags = widget.dream.tags;
  String? _error;

  Future<void> _save(List<String> tags) async {
    // Lo pintamos antes de que el servidor conteste, y si falla lo
    // deshacemos. Se llama actualización optimista, y es lo que hace
    // que una app se sienta rápida aunque la red no lo sea.
    final previous = _tags;

    setState(() {
      _tags = tags;
      _error = null;
    });

    try {
      await DreamsService.instance.updateTags(widget.dream.id, tags);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _tags = previous;
        _error = 'No hemos podido guardar el cambio.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TagEditor(tags: _tags, onChanged: _save),

        if (_error != null) ...[
          const SizedBox(height: 8),
          Text(
            _error!,
            style: styles.bodyMedium?.copyWith(
              fontSize: 12.5,
              color: Colors.redAccent,
            ),
          ),
        ],
      ],
    );
  }
}

/// La misma tarjeta, pero con el título y el relato editables.
///
/// Es un widget aparte y no un modo del otro: mezclar los dos habría
/// llenado la tarjeta de condicionales por todas partes.
class _DreamStoryEditor extends StatelessWidget {
  const _DreamStoryEditor({
    required this.titleController,
    required this.bodyController,
    required this.saving,
    required this.onCancel,
    required this.onSave,
  });

  final TextEditingController titleController;
  final TextEditingController bodyController;
  final bool saving;
  final VoidCallback onCancel;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    // El tema de la app le pone marco y relleno a todos los campos.
    // Aquí sobran los dos: el marco lo pone la tarjeta de fuera.
    const naked = InputDecoration(
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      filled: false,
      isCollapsed: true,
      contentPadding: EdgeInsets.zero,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(21),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(24),
        // En color, para que se vea de un vistazo que está en edición.
        border: Border.all(color: palette.accent, width: 1.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: titleController,
            style: styles.headlineMedium,
            cursorColor: palette.accent,
            maxLines: null,
            textCapitalization: TextCapitalization.sentences,
            decoration: naked.copyWith(hintText: 'Título'),
          ),
          const SizedBox(height: 14),

          Container(height: 1, color: palette.border),
          const SizedBox(height: 14),

          TextField(
            controller: bodyController,
            style: styles.bodyMedium?.copyWith(
              fontSize: 15,
              height: 1.6,
              color: palette.onSurface,
            ),
            cursorColor: palette.accent,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            decoration: naked.copyWith(hintText: 'El relato del sueño'),
          ),
          const SizedBox(height: 22),

          Row(
            children: [
              Expanded(
                child: SecondaryButton(label: 'Cancelar', onTap: onCancel),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: PrimaryButton(
                  label: 'Guardar',
                  onTap: onSave,
                  loading: saving,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// La tarjeta con la fecha, el título y el relato.
class _DreamStoryCard extends StatelessWidget {
  const _DreamStoryCard({
    required this.dream,
    required this.expanded,
    required this.onExpand,
    required this.onEdit,
  });

  final Dream dream;
  final bool expanded;
  final VoidCallback onExpand;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    final bodyStyle = styles.bodyMedium?.copyWith(
      fontSize: 15,
      height: 1.6,
      color: palette.onSurface,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(21),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: palette.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  formatLongDate(dream.createdAt),
                  style: styles.bodyMedium?.copyWith(fontSize: 12.5),
                ),
              ),
              GestureDetector(
                onTap: onEdit,
                // El icono es pequeño: el padding le da área tocable.
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Icon(
                    Icons.edit_outlined,
                    size: 18,
                    color: palette.onSurfaceMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          Text(dream.title, style: styles.headlineMedium),
          const SizedBox(height: 14),

          if (expanded)
            Text(dream.body, style: bodyStyle)
          else
            _FadedStory(text: dream.body, style: bodyStyle),

          if (!expanded) ...[
            const SizedBox(height: 18),
            _ExpandButton(onTap: onExpand),
          ],

          const SizedBox(height: 20),

          // Una línea fina para que las etiquetas no se lean como
          // parte del relato. border y no cardBorder: el segundo es
          // transparente en el tema oscuro y aquí no se vería nada.
          Container(height: 1, color: palette.border),
          const SizedBox(height: 16),

          _DreamTags(dream: dream),
        ],
      ),
    );
  }
}

/// El relato recortado, desvaneciéndose por abajo.
class _FadedStory extends StatelessWidget {
  const _FadedStory({required this.text, required this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      // El degradado no pinta color: se usa como máscara de opacidad.
      shaderCallback: (bounds) => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Colors.white, Colors.transparent],
        stops: [0.0, 0.6, 1.0],
      ).createShader(bounds),
      blendMode: BlendMode.dstIn,
      child: Text(text, maxLines: 7, overflow: TextOverflow.clip, style: style),
    );
  }
}

class _ExpandButton extends StatelessWidget {
  const _ExpandButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: palette.border,
            ),
            child: Icon(Icons.add, size: 20, color: palette.onSurface),
          ),
          const SizedBox(width: 12),
          Text(
            'Ver sueño completo',
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(fontSize: 14, color: palette.accent),
          ),
        ],
      ),
    );
  }
}

/// La tarjeta lila con la lectura de la IA.
class _InterpretationCard extends StatelessWidget {
  const _InterpretationCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.badge,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: palette.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.auto_awesome,
                size: 20,
                color: palette.accent,
              ),
              const SizedBox(width: 10),
              Text('Una mirada a tu sueño', style: styles.titleMedium),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            text,
            style: styles.bodyMedium?.copyWith(
              fontSize: 15,
              height: 1.55,
              color: palette.onSurface,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Lectura de ejemplo · Una mirada, no una certeza.',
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

/// Para los sueños guardados sin analizar.
class _NotAnalyzedCard extends StatelessWidget {
  const _NotAnalyzedCard();

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppPalette.of(context).border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Este sueño aún no tiene lectura', style: styles.titleMedium),
          const SizedBox(height: 10),
          Text(
            'Lo guardaste sin analizar. Puedes pedir su interpretación '
            'cuando quieras.',
            style: styles.bodyMedium?.copyWith(fontSize: 13.5),
          ),
        ],
      ),
    );
  }
}

