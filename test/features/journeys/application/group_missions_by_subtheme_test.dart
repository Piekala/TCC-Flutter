import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/data/models/appendix_model.dart';
import 'package:gotd/app/data/models/item_model.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/roadmap_detail_model.dart';
import 'package:gotd/app/data/models/subtheme_model.dart';
import 'package:gotd/app/features/journeys/application/group_missions_by_subtheme.dart';

void main() {
  group('groupMissionsBySubtheme', () {
    test('agrupa missoes por subtema sem duplicar ids repetidos', () {
      final details = RoadmapDetailModel(
        id: 'roadmap_1',
        subtemas: [
          SubthemeModel(
            id: 'sub_1',
            nome: 'Fundamentos',
            descricao: 'Base',
            ordem: 1,
            apendices: [
              AppendixModel(
                id: 'app_1',
                titulo: 'Introdução',
                descricao: 'Começo',
                missoes: ['mission_1', 'mission_2', 'mission_1'],
              ),
            ],
          ),
        ],
      );

      final missions = [
        _buildMission(id: 'mission_1', titulo: 'Primeira missão'),
        _buildMission(id: 'mission_2', titulo: 'Segunda missão'),
      ];

      final grouped = groupMissionsBySubtheme(details, missions);

      expect(grouped.length, 1);
      expect(grouped.values.single.map((item) => item.id).toList(), [
        'mission_1',
        'mission_2',
      ]);
    });

    test('ignora ids de missão ausentes no carregamento atual', () {
      final details = RoadmapDetailModel(
        id: 'roadmap_2',
        subtemas: [
          SubthemeModel(
            id: 'sub_2',
            nome: 'Prática',
            descricao: 'Aplicação',
            ordem: 2,
            apendices: [
              AppendixModel(
                id: 'app_2',
                titulo: 'Exercícios',
                descricao: 'Lista',
                missoes: ['mission_10', 'mission_inexistente'],
              ),
            ],
          ),
        ],
      );

      final missions = [
        _buildMission(id: 'mission_10', titulo: 'Missão válida'),
      ];

      final grouped = groupMissionsBySubtheme(details, missions);

      expect(grouped.values.single.map((item) => item.id).toList(), ['mission_10']);
    });
  });
}

MissionModel _buildMission({
  required String id,
  required String titulo,
}) {
  return MissionModel(
    id: id,
    titulo: titulo,
    descricaoReal: 'Descrição real',
    descricaoFantasia: 'Descrição fantasia',
    dialogos: const ['Olá'],
    atributosDND: const {'Inteligência': 1},
    itemRecompensa: ItemModel(
      id: 'item_$id',
      nome: 'Item $id',
      descricao: 'Recompensa',
      tipo: 'equipamento',
      efeitos: const {'Inteligência': 1},
    ),
  );
}
