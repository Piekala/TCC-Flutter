import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/features/missions/application/normalize_generated_mission_payload.dart';

void main() {
  group('normalizeGeneratedMissionPayload', () {
    test('injeta id no item e limpa requisitos quando necessario', () {
      final normalized = normalizeGeneratedMissionPayload(
        {
          'titulo': 'Missão',
          'descricaoReal': 'Descrição real',
          'descricaoFantasia': 'Descrição fantasia',
          'xp': 50,
          'dificuldade': 'Médio',
          'status': 'Disponível',
          'dialogos': ['Oi'],
          'atributosDND': {'forca': 1},
          'narrativa': {
            'titulo': 'Narrativa',
            'descricao': 'Texto',
            'dialogos': ['Oi'],
          },
          'itemRecompensa': {
            'nome': 'Grimório',
            'descricao': 'Item de teste',
            'tipo': 'equipamento',
            'efeitos': {'sabedoria': 1},
          },
          'previousMissionId': 'old',
          'itemRequisito': 'item_old',
        },
        generatedItemId: 'item_123',
        forceNoRequirements: true,
      );

      expect(normalized['previousMissionId'], isNull);
      expect(normalized['itemRequisito'], isNull);
      expect(normalized['atributosDND'], {'Força': 1});
      expect(
        (normalized['itemRecompensa'] as Map<String, dynamic>)['id'],
        'item_123',
      );
      expect(
        (normalized['itemRecompensa'] as Map<String, dynamic>)['efeitos'],
        {'Sabedoria': 1},
      );
    });

    test('preserva itemRecompensa nulo sem quebrar o payload', () {
      final normalized = normalizeGeneratedMissionPayload(
        {
          'titulo': 'Missão sem item',
          'descricaoReal': 'Descrição real',
          'descricaoFantasia': 'Descrição fantasia',
          'xp': 20,
          'dificuldade': 'Fácil',
          'status': 'Disponível',
          'dialogos': ['Oi'],
          'atributosDND': {'inteligencia': 2},
          'narrativa': {
            'titulo': 'Narrativa',
            'descricao': 'Texto',
            'dialogos': ['Oi'],
          },
        },
        generatedItemId: 'item_456',
        forceNoRequirements: false,
      );

      expect(normalized['itemRecompensa'], isNull);
      expect(normalized['previousMissionId'], isNull);
      expect(normalized['itemRequisito'], isNull);
      expect(normalized['atributosDND'], {'Inteligência': 2});
    });

    test('falha quando payload obrigatorio esta incompleto', () {
      expect(
        () => normalizeGeneratedMissionPayload(
          {
            'titulo': 'Missão quebrada',
          },
          generatedItemId: 'item_789',
          forceNoRequirements: true,
        ),
        throwsFormatException,
      );
    });
  });
}
