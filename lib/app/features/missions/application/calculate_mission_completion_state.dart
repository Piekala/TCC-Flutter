import 'dart:math';

import 'package:gotd/app/data/models/mission_model.dart';

class MissionCompletionState {
  const MissionCompletionState({
    required this.updatedAttributes,
    required this.level,
    required this.currentXp,
    required this.xpToNextLevel,
    required this.totalXp,
    required this.leveledUp,
  });

  final Map<String, int> updatedAttributes;
  final int level;
  final int currentXp;
  final int xpToNextLevel;
  final int totalXp;
  final bool leveledUp;
}

MissionCompletionState calculateMissionCompletionState({
  required Map<String, dynamic> statsData,
  required MissionModel mission,
  required int Function(int max) pickAttributeIndex,
}) {
  final updatedAttributes = Map<String, int>.from(
    statsData['atributos'] ?? <String, int>{},
  );

  for (final entry in mission.atributosDND.entries) {
    updatedAttributes[entry.key] = (updatedAttributes[entry.key] ?? 0) + entry.value;
  }

  var currentLevel = statsData['level'] ?? 1;
  var currentXp = statsData['currentXp'] ?? 0;
  var xpToNextLevel = statsData['xpToNextLevel'] ?? (pow(currentLevel, 1.5) * 100).round();
  var totalXp = statsData['totalXp'] ?? 0;

  currentXp += mission.xp;
  totalXp += mission.xp;

  var leveledUp = false;
  while (currentXp >= xpToNextLevel) {
    leveledUp = true;
    currentLevel++;
    currentXp -= xpToNextLevel;
    xpToNextLevel = (pow(currentLevel, 1.5) * 100).round();

    if (currentLevel % 4 == 0) {
      const attributePool = <String>[
        'Força',
        'Destreza',
        'Constituição',
        'Inteligência',
        'Sabedoria',
        'Carisma',
      ];
      final selectedAttribute = attributePool[pickAttributeIndex(attributePool.length)];
      updatedAttributes[selectedAttribute] =
          (updatedAttributes[selectedAttribute] ?? 0) + 1;
    }
  }

  return MissionCompletionState(
    updatedAttributes: updatedAttributes,
    level: currentLevel,
    currentXp: currentXp,
    xpToNextLevel: xpToNextLevel,
    totalXp: totalXp,
    leveledUp: leveledUp,
  );
}
