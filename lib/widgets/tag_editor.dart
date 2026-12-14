import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import '../utils/tags.dart';
import 'pill_chip.dart';

/// Las etiquetas de un sueño y un hueco para escribir otra.
///
/// No guarda la lista: la recibe y avisa con la nueva. Quien decide
/// qué etiquetas hay es quien nos usa.
class TagEditor extends StatefulWidget {
  const TagEditor({
    super.key,
    required this.tags,
    required this.onChanged,
    this.focusNode,
  });

  final List<String> tags;
  final ValueChanged<List<String>> onChanged;

  /// Opcional: quien nos usa puede querer enterarse de cuándo se está
  /// escribiendo aquí. En Inicio hace falta; en la hoja de detalle no.
  final FocusNode? focusNode;

  @override
  State<TagEditor> createState() => _TagEditorState();
}

class _TagEditorState extends State<TagEditor> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add(String raw) {
    final tag = normalizeTag(raw);
    _controller.clear();

    if (tag.isEmpty) return;
    if (containsTag(widget.tags, tag)) return;

    widget.onChanged([...widget.tags, tag]);
  }

  void _remove(String tag) {
    widget.onChanged([
      for (final existing in widget.tags)
        if (existing != tag) existing,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final tag in widget.tags)
          RemovableChip(label: tag, onRemove: () => _remove(tag)),

        SizedBox(
          width: 150,
          child: TextField(
            controller: _controller,
            focusNode: widget.focusNode,
            onSubmitted: _add,
            textInputAction: TextInputAction.done,
            maxLength: 20,
            style: styles.bodyMedium?.copyWith(fontSize: 13.5),
            decoration: InputDecoration(
              // Sin esto sale el contador "0/20" debajo.
              counterText: '',
              hintText: widget.tags.isEmpty ? 'Añade una etiqueta' : '+ otra',
              hintStyle: styles.bodyMedium?.copyWith(
                fontSize: 13.5,
                color: palette.onSurfaceMuted,
              ),
              isDense: true,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: false,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
      ],
    );
  }
}