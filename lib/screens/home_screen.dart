import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/moon_orb.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// El controlador es quien guarda de verdad el texto escrito.
  final TextEditingController controller = TextEditingController();

  // Nos dice si el campo tiene el cursor dentro.
  final FocusNode focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Cuando el campo gana o pierde el foco, hay que redibujar.
    focusNode.addListener(_onFocusChanged);
  }

  void _onFocusChanged() => setState(() {});

  @override
  void dispose() {
    focusNode.removeListener(_onFocusChanged);
    focusNode.dispose();
    controller.dispose();
    super.dispose();
  }

  int get wordCount {
    final trimmed = controller.text.trim();
    if (trimmed.isEmpty) return 0;
    // r'\s+' = "uno o más espacios, tabuladores o saltos de línea".
    return trimmed.split(RegExp(r'\s+')).length;
  }

  bool get _hasText => controller.text.trim().isNotEmpty;

  void _onAnalyze() {
    // Paso 6: abrirá el detalle del sueño con la interpretación.
  }

  void onSave() {
    // Paso 7: guardará el sueño en el Diario.
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Guardado en tu Diario')));
  }

  @override
  Widget build(BuildContext context) {
    // ¿Está escribiendo? Lo sabemos por el foco, no por el teclado.
    final isWriting = focusNode.hasFocus;

    return GestureDetector(
      // Al tocar fuera del campo, se cierra el teclado.
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.indigo, AppColors.night],
            stops: [0.0, 0.55],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const _Header(),

                // Al escribir, la luna y el saludo se apartan para dejar sitio.
                if (!isWriting) ...[
                  const SizedBox(height: 28),
                  const MoonOrb(),
                  const SizedBox(height: 18),
                  const _Greeting(name: 'Sara'),
                ],
                const SizedBox(height: 28),

                Expanded(
                  child: _DreamField(
                    controller: controller,
                    focusNode: focusNode,
                    wordCount: wordCount,
                    onChanged: () => setState(() {}),
                  ),
                ),
                const SizedBox(height: 16),

                _Actions(
                  enabled: _hasText,
                  onAnalyze: _onAnalyze,
                  onSave: onSave,
                ),
                const SizedBox(height: 12),

                Text(
                  '¿Sin tiempo ahora? Guárdalo e interprétalo más tarde desde tu Diario',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    color: AppColors.lightMoon.withValues(alpha: 0.45),
                  ),
                ),

                // Hueco para que la barra flotante no tape la nota.
                SizedBox(height: isWriting ? 8 : 88),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// MYSHADOW a la izquierda, la fecha de hoy a la derecha.
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final label = Theme.of(context).textTheme.labelLarge;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('MYSHADOW', style: label),
        Text(
          _formatShortDate(DateTime.now()),
          style: label?.copyWith(
            color: AppColors.lightMoon.withValues(alpha: 0.55),
          ),
        ),
      ],
    );
  }
}

/// El saludo según la hora y el titular de la pantalla.
class _Greeting extends StatelessWidget {
  const _Greeting({required this.name});

  final String name;

  String get _salutation {
    final hour = DateTime.now().hour;
    if (hour < 6) return 'Buenas noches';
    if (hour < 13) return 'Buenos días';
    if (hour < 21) return 'Buenas tardes';
    return 'Buenas noches';
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      children: [
        Text('$_salutation, $name', style: text.bodyMedium),
        const SizedBox(height: 10),
        Text(
          '¿Qué soñaste',
          style: text.displayLarge,
          textAlign: TextAlign.center,
        ),
        Text(
          'anoche?',
          style: text.displayLarge?.copyWith(
            fontStyle: FontStyle.italic,
            color: AppColors.lavender,
          ),
        ),
      ],
    );
  }
}

/// La tarjeta donde se escribe el sueño.
class _DreamField extends StatelessWidget {
  const _DreamField({
    required this.controller,
    required this.focusNode,
    required this.wordCount,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final int wordCount;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    final dreamStyle = text.headlineMedium?.copyWith(
      fontSize: 19,
      height: 1.45,
    );

    final hintStyle = text.bodyMedium?.copyWith(
      fontSize: 12,
      color: AppColors.lightMoon.withValues(alpha: 0.45),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              onChanged: (_) => onChanged(),
              expands: true,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              textAlignVertical: TextAlignVertical.top,
              cursorColor: AppColors.lavender,
              style: dreamStyle,
              decoration: InputDecoration(
                border: InputBorder.none,
                isCollapsed: true,
                hintText: 'Cuéntalo tal como lo recuerdas,\naunque no tenga sentido...',
                hintStyle: dreamStyle?.copyWith(
                  color: AppColors.lightMoon.withValues(alpha: 0.35),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Escribe o toca el micro para dictar',
                      style: hintStyle,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$wordCount ${wordCount == 1 ? 'palabra' : 'palabras'}',
                      style: hintStyle,
                    ),
                  ],
                ),
              ),
              const _MicButton(),
            ],
          ),
        ],
      ),
    );
  }
}

class _MicButton extends StatelessWidget {
  const _MicButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
        width: 46,
        height: 46,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.violet.withValues(alpha: 0.33),
        ),
        child: const Icon(
          Icons.mic_none_rounded,
          size: 22,
          color: AppColors.lightMoon,
        ),
      ),
    );
  }
}

/// Los botones Analizar y Guardar.
class _Actions extends StatelessWidget {
  const _Actions({
    required this.enabled,
    required this.onAnalyze,
    required this.onSave,
  });

  final bool enabled;
  final VoidCallback onAnalyze;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final label = Theme.of(context).textTheme.titleMedium;

    return Opacity(
      // Mientras no haya texto, los botones se ven apagados.
      opacity: enabled ? 1.0 : 0.45,
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: enabled ? onAnalyze : null,
              child: Container(
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    colors: [AppColors.lightMoon, AppColors.cream],
                  ),
                  boxShadow: enabled
                      ? [
                          BoxShadow(
                            color: AppColors.lightMoon.withValues(alpha: 0.28),
                            blurRadius: 26,
                            spreadRadius: 1,
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.auto_awesome,
                      size: 18,
                      color: AppColors.night,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Analizar',
                      style: label?.copyWith(color: AppColors.night),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: enabled ? onSave : null,
              child: Container(
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: AppColors.lightMoon.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.bookmark_border_rounded,
                      size: 18,
                      color: AppColors.lightMoon,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Guardar',
                      style: label?.copyWith(color: AppColors.lightMoon),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

const List<String> _monthLabels = [
  'ENE',
  'FEB',
  'MAR',
  'ABR',
  'MAY',
  'JUN',
  'JUL',
  'AGO',
  'SEP',
  'OCT',
  'NOV',
  'DIC',
];

/// Convierte un DateTime en "12 NOV".
String _formatShortDate(DateTime date) {
  return '${date.day} ${_monthLabels[date.month - 1]}';
}
