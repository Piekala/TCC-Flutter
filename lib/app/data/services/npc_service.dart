import 'dart:math';
import 'package:gotd/app/data/models/npc_model.dart';

class NpcService {
  final Random _random = Random();
  
  final List<NpcModel> _allNpcs = [
    // NpcModel(id: 'npc_monge', name: 'Monge Jin', imagePath: 'assets/images/npc/jin_npc.webp'),
    // NpcModel(id: 'npc_errante', name: 'Errante Zero', imagePath: 'assets/images/npc/zero_npc.webp'),
    // NpcModel(id: 'npc_elfa', name: 'Elfa Lire', imagePath: 'assets/images/npc/lire_npc.webp'),
    // NpcModel(id: 'npc_mercenario', name: 'Mercenário Lupus', imagePath: 'assets/images/npc/lupus_npc.webp'),
    // NpcModel(id: 'npc_curandeiro', name: 'MingHwarin', imagePath: 'assets/images/npc/hwarin_npc.webp'),
    // NpcModel(id: 'npc_rei', name: 'Dio Von BurningCanyon', imagePath: 'assets/images/npc/dio_npc.webp'),
    // NpcModel(id: 'npc_rainha', name: 'Rey Von CrimsonRiver', imagePath: 'assets/images/npc/rey_npc.webp'),
    // NpcModel(id: 'npc_cavaleiro', name: 'Cavaleiro Werner', imagePath: 'assets/images/npc/werner_npc.webp'),
    // NpcModel(id: 'npc_druida', name: 'Druida Ryan', imagePath: 'assets/images/npc/ryan_npc.webp'),
    // NpcModel(id: 'npc_bardo', name: 'Dançarina Amy', imagePath: 'assets/images/npc/amy_npc.webp'),
    NpcModel(id: 'npc_bardo', name: 'Ana Carolina', imagePath: 'assets/images/npc/ana_npc.png'),

  ];

  NpcModel getRandomNpc() {
    if (_allNpcs.isEmpty) {
      return NpcModel(id: 'default', name: 'NPC Padrão', imagePath: 'assets/images/npc/npc_sabio.webp');
    }
    return _allNpcs[_random.nextInt(_allNpcs.length)];
  }
}