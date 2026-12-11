import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

/// Un campo de formulario con su etiqueta encima.
class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.validator,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.suffix,
  });

  final String label;
  final String hint;
  final TextEditingController controller;

  /// Devuelve null si el valor vale, o el mensaje de error si no.
  final FormFieldValidator<String>? validator;

  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  /// Lo que va dentro del campo, a la derecha: el ojo de la contraseña.
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: styles.bodyMedium?.copyWith(
            fontSize: 13,
            color: palette.onSurfaceMuted,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          validator: validator,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          cursorColor: palette.accent,
          style: styles.bodyMedium?.copyWith(color: palette.onSurface),
          decoration: InputDecoration(hintText: hint, suffixIcon: suffix),
        ),
      ],
    );
  }
}