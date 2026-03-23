class NormalizedJourneySubmission {
  const NormalizedJourneySubmission({
    required this.title,
    required this.category,
  });

  final String title;
  final String category;
}

NormalizedJourneySubmission? normalizeJourneySubmission({
  required String title,
  required String category,
}) {
  final normalizedTitle = title.trim();
  if (normalizedTitle.isEmpty) {
    return null;
  }

  final normalizedCategory = category.trim().isEmpty ? 'Geral' : category.trim();

  return NormalizedJourneySubmission(
    title: normalizedTitle,
    category: normalizedCategory,
  );
}
