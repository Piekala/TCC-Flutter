const Map<String, String> _attributeAliases = {
  'forca': 'Força',
  'força': 'Força',
  'destreza': 'Destreza',
  'constituicao': 'Constituição',
  'constituição': 'Constituição',
  'inteligencia': 'Inteligência',
  'inteligência': 'Inteligência',
  'sabedoria': 'Sabedoria',
  'carisma': 'Carisma',
};

String? canonicalizeDndAttributeKey(String key) {
  final normalizedKey = key.trim().toLowerCase();
  return _attributeAliases[normalizedKey];
}

Map<String, int> normalizeDndAttributeMap(Map<dynamic, dynamic> rawAttributes) {
  final normalized = <String, int>{};

  for (final entry in rawAttributes.entries) {
    final key = entry.key;
    final value = entry.value;
    if (key is! String || value is! int) {
      continue;
    }

    final canonicalKey = canonicalizeDndAttributeKey(key);
    if (canonicalKey == null) {
      continue;
    }

    normalized[canonicalKey] = value;
  }

  return normalized;
}

Map<String, dynamic> normalizeItemEffects(Map<dynamic, dynamic> rawEffects) {
  final normalized = <String, dynamic>{};

  for (final entry in rawEffects.entries) {
    final key = entry.key;
    final value = entry.value;
    if (key is! String) {
      continue;
    }

    final canonicalKey = canonicalizeDndAttributeKey(key);
    if (canonicalKey != null && value is int) {
      normalized[canonicalKey] = value;
      continue;
    }

    if (key == 'cura' && value is int) {
      normalized['cura'] = value;
      continue;
    }

    if (key == 'bonusTemporario' && value is Map) {
      normalized['bonusTemporario'] = Map<String, dynamic>.from(value);
    }
  }

  return normalized;
}
