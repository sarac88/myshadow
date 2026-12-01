const List<String> monthsShort = [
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

const List<String> monthsLong = [
  'enero',
  'febrero',
  'marzo',
  'abril',
  'mayo',
  'junio',
  'julio',
  'agosto',
  'septiembre',
  'octubre',
  'noviembre',
  'diciembre',
];

/// "12 NOV" — para la cabecera de Inicio.
String formatShortDate(DateTime date) {
  return '${date.day} ${monthsShort[date.month - 1]}';
}

/// "11 NOV · 07:32" — para las tarjetas del Diario.
String formatCardDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '$day ${monthsShort[date.month - 1]} · $hour:$minute';
}

/// "NOVIEMBRE 2026" — para separar los meses en la lista.
String formatMonthTitle(DateTime date) {
  return '${monthsLong[date.month - 1].toUpperCase()} ${date.year}';
}

/// "11 de noviembre de 2026 · 07:32" — para el detalle del sueño.
String formatLongDate(DateTime date) {
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '${date.day} de ${monthsLong[date.month - 1]} '
      'de ${date.year} · $hour:$minute';
}
