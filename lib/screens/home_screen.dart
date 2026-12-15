import 'dart:async';

import 'package:flutter/material.dart';
import 'package:my_shadow/widgets/wordmark.dart';

import '../data/mock_dreams.dart';
import '../models/dream.dart';
import '../theme/app_palette.dart';
import '../utils/dates.dart';
import '../utils/layout.dart';
import '../widgets/buttons.dart';
import '../services/auth_service.dart';
import '../services/dictation_service.dart';
import '../widgets/moon_orb.dart';
import '../widgets/tag_editor.dart';
import '../widgets/theme_toggle_button.dart';
import 'dream_detail_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onDreamCreated,
    required this.onOpenJournal,
  });

  /// Guarda un sueño nuevo y devuelve el id que le ha tocado.
  final String Function(Dream) onDreamCreated;

  /// Pide al armazón que cambie a la pestaña Diario.
  final VoidCallback onOpenJournal;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// El controlador es quien guarda de verdad el texto escrito.
  final TextEditingController controller = TextEditingController();

  /// Las etiquetas que se le están poniendo al sueño en marcha.
  /// No es final: al guardar y al editar se sustituye la lista entera.
  List<String> _tags = [];

  bool _listening = false;

  /// El nombre de la cuenta, para el saludo. Null si todavía no ha llegado.
  String? _name = AuthService.instance.displayName;
  StreamSubscription<String?>? _nameSubscription;

  /// Lo que ya había escrito antes de empezar a dictar. El motor
  /// devuelve siempre la frase entera desde el principio, así que lo
  /// dictado hay que pegarlo detrás de esto y no encima.
  String _textBeforeDictation = '';

  // Nos dice si el campo tiene el cursor dentro.
  final FocusNode focusNode = FocusNode();

  /// El del campito de las etiquetas. Lo necesitamos aquí porque la
  /// pantalla se reorganiza según se esté escribiendo o no, y escribir
  /// una etiqueta cuenta igual que escribir el relato.
  final FocusNode tagFocusNode = FocusNode();

  /// ¿Se está escribiendo en algún sitio de la tarjeta?
  bool get _isWriting => focusNode.hasFocus || tagFocusNode.hasFocus;

  @override
  void initState() {
    super.initState();
    // Cuando cualquiera de los dos gana o pierde el foco, hay que redibujar.
    focusNode.addListener(_onFocusChanged);
    tagFocusNode.addListener(_onFocusChanged);

    _nameSubscription = AuthService.instance.nameChanges().listen((name) {
      if (mounted) setState(() => _name = name);
    });
  }

  void _onFocusChanged() => setState(() {});

  Future<void> _toggleDictation() async {
    if (_listening) {
      await DictationService.instance.stop();
      if (mounted) setState(() => _listening = false);
      return;
    }

    final ready = await DictationService.instance.prepare();
    if (!mounted) return;

    if (!ready) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              'No podemos usar el micrófono. Revisa el permiso en Ajustes.',
            ),
          ),
        );
      return;
    }

    // El motor para solo cuando te callas un rato. Cuando lo haga,
    // que se entere el botón.
    DictationService.instance.onStopped = () {
      if (mounted) setState(() => _listening = false);
    };

    _textBeforeDictation = controller.text;
    focusNode.unfocus();
    setState(() => _listening = true);

    await DictationService.instance.start((words) {
      if (!mounted) return;

      final needsSpace =
          _textBeforeDictation.isNotEmpty &&
          !_textBeforeDictation.endsWith(' ');

      controller.text =
          '$_textBeforeDictation${needsSpace ? ' ' : ''}$words';

      // Sin esto el cursor se queda al principio y lo siguiente que
      // escribas a mano entra por delante de lo dictado.
      controller.selection = TextSelection.collapsed(
        offset: controller.text.length,
      );

      setState(() {});
    });
  }

  @override
  void dispose() {
    // Si nos vamos mientras escucha, que no se quede el micro abierto
    // ni el servicio llamando a una pantalla que ya no existe.
    DictationService.instance.onStopped = null;
    if (_listening) DictationService.instance.stop();

    _nameSubscription?.cancel();
    focusNode.removeListener(_onFocusChanged);
    focusNode.dispose();
    tagFocusNode.removeListener(_onFocusChanged);
    tagFocusNode.dispose();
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

  /// Deja el campo limpio después de guardar.
  void _clearField() {
    controller.clear();
	_tags = [];
    focusNode.unfocus();
    setState(() {});
  }

  void _onAnalyze() {
    final dream = Dream.draft(
      controller.text,
	  tags: _tags,
      interpretation: fakeInterpretation(),
    );

    final id = widget.onDreamCreated(dream);

    _clearField();
    // Con el id ya puesto, la hoja puede editarle las etiquetas.
    showDreamDetail(context, dream.copyWith(id: id));
  }

  void _onSave() {
    final dream = Dream.draft(controller.text, tags: _tags);
    widget.onDreamCreated(dream);
    _clearField();

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Guardado en tu Diario')));
    widget.onOpenJournal();
  }

  @override
  Widget build(BuildContext context) {
    // ¿Está escribiendo? Lo sabemos por el foco, no por el teclado.
    final isWriting = _isWriting;
	final palette = AppPalette.of(context);

    return GestureDetector(
      // Al tocar fuera del campo, se cierra el teclado.
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [palette.backgroundTop, palette.background],
            stops: const [0.0, 0.55],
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
                  _Greeting(name: _name),
                ],
                const SizedBox(height: 28),

                Expanded(
                  child: _DreamField(
                    controller: controller,
                    focusNode: focusNode,
                    wordCount: wordCount,
                    onChanged: () => setState(() {}),
                    tags: _tags,
                    onTagsChanged: (tags) => setState(() => _tags = tags),
                    listening: _listening,
                    onMicTap: _toggleDictation,
                    tagFocusNode: tagFocusNode,
                  ),
                ),
                const SizedBox(height: 16),

                _Actions(
                  enabled: _hasText,
                  onAnalyze: _onAnalyze,
                  onSave: _onSave,
                ),
                const SizedBox(height: 12),

                Text(
                  '¿Sin tiempo ahora? Guárdalo e interprétalo más tarde desde tu Diario',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    color: palette.onSurfaceMuted,
                  ),
                ),

                // Hueco para que la barra flotante nunca tape los botones.
                SizedBox(height: navBarSpace(context)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// MYSHADOW a la izquierda; la fecha y el botón de la luna a la derecha.
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final label = Theme.of(context).textTheme.labelLarge;
    final palette = AppPalette.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Wordmark(),

        // La fecha y la luna viajan juntas, pegadas al borde derecho.
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              formatShortDate(DateTime.now()),
              style: label?.copyWith(color: palette.onSurfaceMuted),
            ),
            const SizedBox(width: 6),
            const ThemeToggleButton(),
          ],
        ),
      ],
    );
  }
}

/// El saludo según la hora y el titular de la pantalla.
class _Greeting extends StatelessWidget {
  const _Greeting({required this.name});

  /// Null mientras no sepamos el nombre: entonces saludamos sin él.
  final String? name;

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
    final palette = AppPalette.of(context);

    final who = name?.trim() ?? '';
    final greeting = who.isEmpty ? _salutation : '$_salutation, $who';

    return Column(
      children: [
        Text(greeting, style: text.bodyMedium),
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
            color: palette.accent,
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
    required this.tags,
    required this.onTagsChanged,
    required this.listening,
    required this.onMicTap,
    required this.tagFocusNode,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final int wordCount;
  final VoidCallback onChanged;
  final List<String> tags;
  final ValueChanged<List<String>> onTagsChanged;
  final bool listening;
  final VoidCallback onMicTap;
  final FocusNode tagFocusNode;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    final dreamStyle = text.bodyMedium?.copyWith(
      fontSize: 17,
      height: 1.5,
      color: palette.onSurface,
    );

    final hintStyle = text.bodyMedium?.copyWith(
      fontSize: 12,
      color: palette.onSurfaceMuted,
    );

    // Ahora el único borde es este, así que es él quien avisa de que
    // el campo tiene el cursor dentro.
    // También cuando se escribe una etiqueta: las etiquetas viven dentro
    // de esta tarjeta, así que el borde tiene que seguirlas.
    final isFocused = focusNode.hasFocus || tagFocusNode.hasFocus;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 16, 16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isFocused ? palette.accent : palette.border,
          width: isFocused ? 1.4 : 1,
        ),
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
              cursorColor: palette.accent,
              style: dreamStyle,
              decoration: InputDecoration(
                // El tema de la app le pone borde y relleno a todos los
                // campos. Aquí sobran los dos: el marco lo pone el
                // contenedor de fuera. Y hay que apagarlos uno a uno,
                // porque "border" no manda sobre los otros dos.
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                isCollapsed: true,
                contentPadding: EdgeInsets.zero,
                hintText: 'Cuéntalo tal como lo recuerdas,\naunque no tenga sentido...',
                hintStyle: dreamStyle?.copyWith(
                  color: palette.onSurfaceMuted,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Una línea fina para que las etiquetas no se confundan
          // con el final del relato.
          Container(height: 1, color: palette.border),
          const SizedBox(height: 12),

          TagEditor(
            tags: tags,
            onChanged: onTagsChanged,
            focusNode: tagFocusNode,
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
                      listening
                          ? 'Escuchando… toca el micro para parar'
                          : '$wordCount ${wordCount == 1 ? 'palabra' : 'palabras'}',
                      style: hintStyle,
                    ),
                  ],
                ),
              ),
              _MicButton(active: listening, onTap: onMicTap),
            ],
          ),
        ],
      ),
    );
  }
}

class _MicButton extends StatelessWidget {
  const _MicButton({required this.active, required this.onTap});

  /// ¿Está escuchando ahora mismo?
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        width: 46,
        height: 46,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: active ? palette.accentSoft : palette.softFill,
          border: Border.all(
            color: active ? palette.accentSoft : palette.border,
          ),
        ),
        child: Icon(
          active ? Icons.mic_rounded : Icons.mic_none_rounded,
          size: 22,
          color: active ? palette.onAccentSoft : palette.accent,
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
    return Row(
      children: [
        Expanded(
          child: PrimaryButton(
            label: 'Analizar',
            icon: Icons.auto_awesome,
            enabled: enabled,
            onTap: onAnalyze,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SecondaryButton(
            label: 'Guardar',
            icon: Icons.bookmark_border_rounded,
            enabled: enabled,
            onTap: onSave,
          ),
        ),
      ],
    );
  }
}
