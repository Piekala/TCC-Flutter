import 'dart:math';

class PlayerProgressionResult {
  const PlayerProgressionResult({
    required this.level,
    required this.currentXp,
    required this.xpToNextLevel,
    required this.totalXp,
    required this.didLevelUp,
    required this.bonusAttributes,
  });

  final int level;
  final int currentXp;
  final int xpToNextLevel;
  final int totalXp;
  final bool didLevelUp;
  final Map<String, int> bonusAttributes;
}

PlayerProgressionResult calculatePlayerProgression({
  required Map<String, dynamic>? statsData,
  required int xpGained,
  required int Function(int max) pickAttributeIndex,
}) {
  var currentLevel = statsData?['level'] ?? 1;
  var currentXp = statsData?['currentXp'] ?? 0;
  var xpToNextLevel = statsData?['xpToNextLevel'] ?? (pow(currentLevel, 1.5) * 100).round();
  var totalXp = statsData?['totalXp'] ?? 0;

  currentXp += xpGained;
  totalXp += xpGained;

  final bonusAttributes = <String, int>{};
  var didLevelUp = false;

  while (currentXp >= xpToNextLevel) {
    didLevelUp = true;
    currentLevel++;
    currentXp -= xpToNextLevel;
    xpToNextLevel = (pow(currentLevel, 1.5) * 100).round();

    if (currentLevel % 4 == 0) {
      const attributes = [
        'Força',
        'Destreza',
        'Constituição',
        'Inteligência',
        'Sabedoria',
        'Carisma',
      ];
      final selectedAttribute = attributes[pickAttributeIndex(attributes.length)];
      bonusAttributes[selectedAttribute] =
          (bonusAttributes[selectedAttribute] ?? 0) + 1;
    }
  }

  return PlayerProgressionResult(
    level: currentLevel,
    currentXp: currentXp,
    xpToNextLevel: xpToNextLevel,
    totalXp: totalXp,
    didLevelUp: didLevelUp,
    bonusAttributes: bonusAttributes,
  );
}
