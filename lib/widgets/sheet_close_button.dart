import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

/// El círculo con la equis que cierra una hoja modal.
/// Se llama así y no CloseButton porque ese nombre ya lo usa Flutter.
class SheetCloseButton extends StatelessWidget {
  const SheetCloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return GestureDetector(
      // pop() cierra la hoja: es una ruta más del Navigator.
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        width: 52,
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: palette.border),
        ),
        child: Icon(
          Icons.close_rounded,
          size: 20,
          color: palette.onSurfaceMuted,
        ),
      ),
    );
  }
}
