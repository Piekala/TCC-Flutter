import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/features/journeys/application/normalize_journey_submission.dart';

void main() {
  group('normalizeJourneySubmission', () {
    test('retorna null quando o titulo fica vazio apos trim', () {
      final result = normalizeJourneySubmission(title: '   ', category: 'Estudo');
      expect(result, isNull);
    });

    test('aplica categoria padrao quando vazia', () {
      final result = normalizeJourneySubmission(title: 'Academia', category: '  ');
      expect(result, isNotNull);
      expect(result!.title, 'Academia');
      expect(result.category, 'Geral');
    });
  });
}
