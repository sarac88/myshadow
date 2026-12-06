import 'package:flutter/material.dart';
import 'package:my_shadow/widgets/pill_chip.dart';

import '../models/dream.dart';
import '../theme/app_colors.dart';
import '../utils/dates.dart';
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
                      padding: const EdgeInsets.only(bottom: 96),
                      children: [
                        for (final entry in groups.entries) ...[
                          _MonthHeader(
                            title: entry.key,
                            count: entry.value.length,
                          ),
                          const SizedBox(height: 14),
                          for (final dream in entry.value)
                            DreamCard(
                              dream: dream,
                              onTap: () => showDreamDetail(context, dream),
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

    return TextField(
      controller: controller,
      onChanged: (_) => onChanged(),
      cursorColor: AppColors.lavender,
      style: text.bodyMedium?.copyWith(color: AppColors.lightMoon),
      decoration: InputDecoration(
        hintText: 'Buscar en tus sueños',
        hintStyle: text.bodyMedium?.copyWith(
          color: AppColors.lightMoon.withValues(alpha: 0.4),
        ),
        prefixIcon: Icon(
          Icons.search_rounded,
          color: AppColors.lightMoon.withValues(alpha: 0.5),
        ),
        filled: true,
        fillColor: AppColors.surface,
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

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: text.labelLarge?.copyWith(
            fontSize: 11,
            color: AppColors.lavender.withValues(alpha: 0.85),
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
