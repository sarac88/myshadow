import 'package:flutter/material.dart';

import '../data/mock_dreams.dart';
import '../models/dream.dart';
import '../theme/app_colors.dart';
import '../utils/dates.dart';
import '../widgets/dream_card.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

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
    final tags = <String>{}; // un Set no admite duplicados
    for (final dream in mockDreams) {
      tags.addAll(dream.tags);
    }
    return tags.toList()..sort();
  }

  /// Los sueños que pasan el filtro de búsqueda y de etiqueta.
  List<Dream> get _filteredDreams {
    final query = _searchController.text.trim().toLowerCase();

    final result = mockDreams.where((dream) {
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
            const _JournalHeader(),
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
                              onTap: () {
                                // Paso 6: abrir el detalle del sueño.
                              },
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

class _JournalHeader extends StatelessWidget {
  const _JournalHeader();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Un Text con dos estilos distintos dentro.
              Text.rich(
                const TextSpan(
                  children: [
                    TextSpan(text: 'Diario de '),
                    TextSpan(
                      text: 'sueños',
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        color: AppColors.lavender,
                      ),
                    ),
                  ],
                ),
                style: text.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Un lugar para volver a tus noches.',
                style: text.bodyMedium?.copyWith(fontSize: 13),
              ),
            ],
          ),
        ),
        const _ThemeToggleButton(),
      ],
    );
  }
}

class _ThemeToggleButton extends StatelessWidget {
  const _ThemeToggleButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {}, // Paso 11: cambiar entre tema claro y oscuro.
      child: Container(
        width: 50,
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.violet.withValues(alpha: 0.28),
        ),
        child: const Icon(
          Icons.nightlight_round,
          size: 22,
          color: AppColors.lightMoon,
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
          _TagChip(
            label: 'Todos',
            isActive: activeTag == null,
            onTap: () => onSelected(null),
          ),
          for (final tag in tags)
            _TagChip(
              label: tag,
              isActive: activeTag == tag,
              onTap: () => onSelected(tag),
            ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: isActive ? AppColors.lavender : Colors.transparent,
            borderRadius: BorderRadius.circular(21),
            border: Border.all(
              color: isActive
                  ? AppColors.lavender
                  : AppColors.lightMoon.withValues(alpha: 0.22),
            ),
          ),
          child: Text(
            label,
            style: text.bodyMedium?.copyWith(
              fontSize: 14,
              color: isActive ? AppColors.night : AppColors.lightMoon,
            ),
          ),
        ),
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
