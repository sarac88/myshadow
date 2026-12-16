import 'package:flutter/material.dart';
import 'package:my_shadow/widgets/pill_chip.dart';

import '../models/dream.dart';
import '../services/dreams_service.dart';
import '../theme/app_palette.dart';
import '../utils/dates.dart';
import '../utils/layout.dart';
import '../widgets/dream_card.dart';
import '../widgets/screen_header.dart';
import 'dream_detail_sheet.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key, required this.dreams});

  final List<Dream> dreams;

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final TextEditingController _searchController = TextEditingController();

  /// null = "Todos". Si no, la etiqueta activa.
  String? _activeTag;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Todas las etiquetas que existen, sin repetir y ordenadas.
  List<String> get _allTags {
    final tags = <String>{};
    for (final dream in widget.dreams) {
      tags.addAll(dream.tags);
    }
    return tags.toList()..sort();
  }

  /// Los sueños que pasan el filtro de búsqueda y de etiqueta.
  List<Dream> get _filteredDreams {
    final query = _searchController.text.trim().toLowerCase();

    final result = widget.dreams.where((dream) {
      final matchesTag = _activeTag == null || dream.tags.contains(_activeTag);

      final matchesQuery =
          query.isEmpty ||
          dream.title.toLowerCase().contains(query) ||
          dream.body.toLowerCase().contains(query);

      return matchesTag && matchesQuery;
    }).toList();

    // Más recientes primero.
    result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return result;
  }

  /// Agrupa los sueños por mes, conservando el orden.
  Map<String, List<Dream>> get _dreamsByMonth {
    final groups = <String, List<Dream>>{};
    for (final dream in _filteredDreams) {
      final key = formatMonthTitle(dream.createdAt);
      groups.putIfAbsent(key, () => []).add(dream);
    }
    return groups;
  }

  /// Pregunta antes de borrar. Devolver false hace que la tarjeta
  /// vuelva a su sitio sola, sin que haya que tocar nada más.
  Future<bool> _confirmDelete(Dream dream) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Borrar este sueño?'),
        content: Text('«${dream.title}» se irá de tu diario.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Borrar'),
          ),
        ],
      ),
    );

    // null cuando se cierra tocando fuera: ante la duda, no borrar.
    return confirmed ?? false;
  }

  void _delete(Dream dream) {
    DreamsService.instance.deleteDream(dream.id);

    // El truco del deshacer: nos quedamos con el objeto entero en esta
    // función. Mientras el aviso siga en pantalla, el sueño sigue vivo
    // aquí dentro aunque ya no esté en el servidor.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('«${dream.title}» borrado'),
          duration: const Duration(seconds: 4),
          // Con un botón, Flutter deja el aviso fijo hasta que lo tocas.
          // Así vuelve a mandar la duración.
          persist: false,
          action: SnackBarAction(
            label: 'Deshacer',
            onPressed: () => DreamsService.instance.restoreDream(dream),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final groups = _dreamsByMonth;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const ScreenHeader(
              title: 'Diario de ',
              titleAccent: 'sueños',
              subtitle: 'Un lugar para volver a tus noches.',
            ),
            const SizedBox(height: 22),

            _SearchField(
              controller: _searchController,
              onChanged: () => setState(() {}),
            ),
            const SizedBox(height: 18),

            _TagFilters(
              tags: _allTags,
              activeTag: _activeTag,
              onSelected: (tag) => setState(() => _activeTag = tag),
            ),
            const SizedBox(height: 22),

            Expanded(
              child: groups.isEmpty
                  ? const _EmptyState()
                  : ListView(
                      // Hueco para que la barra flotante no tape el último sueño.
                      padding: EdgeInsets.only(bottom: navBarSpace(context)),
                      children: [
                        for (final entry in groups.entries) ...[
                          _MonthHeader(
                            title: entry.key,
                            count: entry.value.length,
                          ),
                          const SizedBox(height: 14),
                          for (final dream in entry.value)
                            Dismissible(
                              // Sin key, Dismissible no distingue una
                              // tarjeta de otra y te borra la equivocada.
                              key: ValueKey(dream.id),
                              direction: DismissDirection.endToStart,
                              background: const _DeleteBackground(),
                              confirmDismiss: (_) => _confirmDelete(dream),
                              onDismissed: (_) => _delete(dream),
                              child: DreamCard(
                                dream: dream,
                                onTap: () => showDreamDetail(context, dream),
                              ),
                            ),
                          const SizedBox(height: 10),
                        ],
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return TextField(
      controller: controller,
      onChanged: (_) => onChanged(),
      cursorColor: palette.accent,
      style: text.bodyMedium?.copyWith(color: palette.onSurface),
      decoration: InputDecoration(
        hintText: 'Buscar en tus sueños',
        hintStyle: text.bodyMedium?.copyWith(color: palette.onSurfaceMuted),
        prefixIcon: Icon(Icons.search_rounded, color: palette.onSurfaceMuted),
        filled: true,
        fillColor: palette.surface,
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _TagFilters extends StatelessWidget {
  const _TagFilters({
    required this.tags,
    required this.activeTag,
    required this.onSelected,
  });

  final List<String> tags;
  final String? activeTag;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          PillChip(
            label: 'Todos',
            isActive: activeTag == null,
            onTap: () => onSelected(null),
          ),
          for (final tag in tags)
            PillChip(
              label: tag,
              isActive: activeTag == tag,
              onTap: () => onSelected(tag),
            ),
        ],
      ),
    );
  }
}

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: text.labelLarge?.copyWith(
            fontSize: 11,
            color: palette.accent,
          ),
        ),
        Text(
          '$count ${count == 1 ? 'sueño' : 'sueños'}',
          style: text.bodyMedium?.copyWith(fontSize: 12),
        ),
      ],
    );
  }
}

/// Lo que asoma por detrás de la tarjeta al deslizarla.
class _DeleteBackground extends StatelessWidget {
  const _DeleteBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      // El mismo margen y el mismo radio que DreamCard, o el rojo
      // se cuela por los bordes y entre tarjeta y tarjeta.
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.only(right: 24),
      alignment: Alignment.centerRight,
      decoration: BoxDecoration(
        color: Colors.redAccent.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Icon(
        Icons.delete_outline_rounded,
        color: Colors.white,
        size: 24,
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'No hay sueños que coincidan.',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
