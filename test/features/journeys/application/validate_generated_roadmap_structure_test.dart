import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/features/journeys/application/validate_generated_roadmap_structure.dart';

void main() {
  group('validateGeneratedRoadmapSubtheme', () {
    test('valida e preserva estrutura completa', () {
      final validated = validateGeneratedRoadmapSubtheme(
        {
          'id': 'subtema_1',
          'nome': 'Fundamentos',
          'descricao': 'Base da jornada',
          'ordem': 3,
          'apendices': [
            {
              'id': 'ap_1',
              'titulo': 'Introdução',
              'descricao': 'Primeiros passos',
              'missoes': [],
            },
          ],
        },
        fallbackOrder: 1,
      );

      expect(validated['ordem'], 3);
      expect((validated['apendices'] as List).length, 1);
    });

    test('usa ordem fallback quando ordem e invalida', () {
      final validated = validateGeneratedRoadmapSubtheme(
        {
          'id': 'subtema_1',
          'nome': 'Fundamentos',
          'descricao': 'Base da jornada',
          'ordem': 0,
          'apendices': [
            {
              'id': 'ap_1',
              'titulo': 'Introdução',
              'descricao': 'Primeiros passos',
              'missoes': [],
            },
          ],
        },
        fallbackOrder: 2,
      );

      expect(validated['ordem'], 2);
    });

    test('falha quando apendices estao ausentes', () {
      expect(
        () => validateGeneratedRoadmapSubtheme(
          {
            'id': 'subtema_1',
            'nome': 'Fundamentos',
            'descricao': 'Base da jornada',
            'apendices': [],
          },
          fallbackOrder: 1,
        ),
        throwsFormatException,
      );
    });
  });
}
