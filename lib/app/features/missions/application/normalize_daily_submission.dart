String? normalizeDailySubmission(String name) {
  final normalizedName = name.trim();
  if (normalizedName.isEmpty) {
    return null;
  }
  return normalizedName;
}
