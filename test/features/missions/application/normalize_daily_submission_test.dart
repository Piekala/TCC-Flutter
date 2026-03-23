import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/features/missions/application/normalize_daily_submission.dart';

void main() {
  group('normalizeDailySubmission', () {
    test('retorna null para nome vazio apos trim', () {
      expect(normalizeDailySubmission('   '), isNull);
    });

    test('normaliza espacos extras', () {
      expect(normalizeDailySubmission('  Estudar  '), 'Estudar');
    });
  });
}
