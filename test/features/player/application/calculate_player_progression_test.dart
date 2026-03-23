import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/features/player/application/calculate_player_progression.dart';

void main() {
  group('calculatePlayerProgression', () {
    test('sobe de nivel e preserva xp restante', () {
      final result = calculatePlayerProgression(
        statsData: {
          'level': 1,
          'currentXp': 90,
          'xpToNextLevel': 100,
          'totalXp': 90,
        },
        xpGained: 25,
        pickAttributeIndex: (_) => 0,
      );

      expect(result.level, 2);
      expect(result.currentXp, 15);
      expect(result.totalXp, 115);
      expect(result.didLevelUp, isTrue);
    });

    test('concede bonus de atributo em nivel multiplo de quatro', () {
      final result = calculatePlayerProgression(
        statsData: {
          'level': 3,
          'currentXp': 250,
          'xpToNextLevel': 282,
          'totalXp': 400,
        },
        xpGained: 50,
        pickAttributeIndex: (_) => 4,
      );

      expect(result.level, 4);
      expect(result.didLevelUp, isTrue);
      expect(result.bonusAttributes, {'Sabedoria': 1});
    });
  });
}
