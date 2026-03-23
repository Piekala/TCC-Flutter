import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/data/models/item_model.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/roadmap_model.dart';

void main() {
  group('serialization compatibility', () {
    test('RoadmapModel escreve apenas campos canonicos', () {
      const roadmap = RoadmapModel(
        id: 'roadmap-1',
        tema: 'Academia',
        descricao: 'Estudo',
        criadoPor: 'IA',
        subtemas: ['subtema-1'],
        totalMissionsCount: 3,
        completedMissionsCount: 1,
      );

      final firestore = roadmap.toFirestore();

      expect(firestore['tema'], 'Academia');
      expect(firestore.containsKey('title'), isFalse);
      expect(firestore.containsKey('category'), isFalse);
    });

    test('MissionModel escreve apenas campos canonicos', () {
      final mission = MissionModel(
        id: 'mission-1',
        titulo: 'Missão',
        descricaoReal: 'Descrição',
        descricaoFantasia: 'Fantasia',
        dialogos: const ['Oi'],
        atributosDND: const {'Força': 1},
        itemRecompensa: const ItemModel(
          id: 'item-1',
          nome: 'Espada',
          descricao: 'Uma espada',
          tipo: 'equipamento',
          efeitos: {'Força': 1},
        ),
        xp: 50,
      );

      final firestore = mission.toFirestore();

      expect(firestore['titulo'], 'Missão');
      expect(firestore.containsKey('nomeFantasia'), isFalse);
      expect(firestore.containsKey('recompensaItem'), isFalse);
      expect(firestore.containsKey('recompensaXp'), isFalse);
      expect(firestore.containsKey('itemRequeridoId'), isFalse);
    });

    test('ItemModel escreve apenas campos canonicos', () {
      const item = ItemModel(
        id: 'item-1',
        nome: 'Amuleto',
        descricao: 'Um amuleto raro',
        tipo: 'equipamento',
        efeitos: {'Sabedoria': 1},
      );

      final map = item.toMap();

      expect(map['nome'], 'Amuleto');
      expect(map.containsKey('bonusAtributos'), isFalse);
    });
  });
}
