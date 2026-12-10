/// Validadores compartidos por las pantallas de acceso.
/// Devuelven null si el valor vale, o el mensaje de error si no.
library;

String? validateName(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Dinos cómo llamarte';
  if (text.length < 2) return 'Demasiado corto';
  return null;
}

String? validateEmail(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Escribe tu correo';
  if (!text.contains('@') || !text.contains('.')) {
    return 'Ese correo no parece válido';
  }
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) return 'Escribe tu contraseña';
  if (value.length < 8) return 'Mínimo 8 caracteres';
  return null;
}