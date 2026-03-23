import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/features/missions/application/calculate_mission_completion_state.dart';

void main() {
  group('calculateMissionCompletionState', () {
    test('aplica atributos, xp e level up simples', () {
      final result = calculateMissionCompletionState(
        statsData: {
          'atributos': {'Inteligência': 10},
          'level': 1,
          'currentXp': 50,
          'xpToNextLevel': 100,
          'totalXp': 50,
        },
        mission: _buildMission(xp: 70, atributosDnd: const {'Inteligência': 2}),
        pickAttributeIndex: (_) => 0,
      );

      expect(result.updatedAttributes['Inteligência'], 12);
      expect(result.level, 2);
      expect(result.currentXp, 20);
      expect(result.totalXp, 120);
      expect(result.leveledUp, isTrue);
    });

    test('concede atributo extra ao alcançar nível múltiplo de quatro', () {
      final result = calculateMissionCompletionState(
        statsData: {
          'atributos': {'Força': 10, 'Sabedoria': 9},
          'level': 3,
          'currentXp': 250,
          'xpToNextLevel': 282,
          'totalXp': 400,
        },
        mission: _buildMission(xp: 50, atributosDnd: const {'Sabedoria': 1}),
        pickAttributeIndex: (_) => 5,
      );

      expect(result.level, 4);
      expect(result.updatedAttributes['Sabedoria'], 10);
      expect(result.updatedAttributes['Carisma'], 1);
    });
  });
}

MissionModel _buildMission({
  required int xp,
  required Map<String, int> atributosDnd,
}) {
  return MissionModel(
    id: 'mission_1',
    titulo: 'Missão',
    descricaoReal: 'Descrição real',
    descricaoFantasia: 'Descrição fantasia',
    dialogos: const ['Olá'],
    atributosDND: atributosDnd,
    xp: xp,
  );
}
