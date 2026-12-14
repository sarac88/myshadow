String normalizeTag(String raw) {
  final clean = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (clean.isEmpty) return '';

  return clean[0].toUpperCase() + clean.substring(1);
}

bool containsTag(List<String> tags, String tag) {
  final lower = tag.toLowerCase();
  return tags.any((existing) => existing.toLowerCase() == lower);
}