import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/features/missions/application/complete_mission_use_case.dart';
import 'package:gotd/app/features/missions/domain/contracts/mission_completion_contracts.dart';

class _FakeMissionCompletionGateway implements MissionCompletionGateway {
  _FakeMissionCompletionGateway(this.result);

  final MissionCompletionResult result;
  String? userId;
  String? roadmapId;
  MissionModel? mission;

  @override
  Future<MissionCompletionResult> completeMissionAndApplyRewards(
    String userId,
    String roadmapId,
    MissionModel mission,
  ) async {
    this.userId = userId;
    this.roadmapId = roadmapId;
    this.mission = mission;
    return result;
  }
}

class _FakeMissionAnalyticsGateway implements MissionAnalyticsGateway {
  String? missionId;
  String? missionType;
  int callCount = 0;

  @override
  Future<void> logMissionCompleted(String missionId, String missionType) async {
    this.missionId = missionId;
    this.missionType = missionType;
    callCount++;
  }
}

void main() {
  group('CompleteMissionUseCase', () {
    test('registra analytics quando a missao e concluida', () async {
      final mission = MissionModel(
        id: 'mission-1',
        titulo: 'Treino',
        descricaoReal: 'Descricao',
        descricaoFantasia: 'Fantasia',
        dialogos: const ['Oi'],
        atributosDND: const {'Forca': 1},
      );
      final gateway = _FakeMissionCompletionGateway(
        const MissionCompletionResult(
          completed: true,
          newLevel: 2,
          leveledUp: true,
        ),
      );
      final analytics = _FakeMissionAnalyticsGateway();
      final useCase = CompleteMissionUseCase(
        missionCompletionGateway: gateway,
        missionAnalyticsGateway: analytics,
      );

      final result = await useCase(
        CompleteMissionParams(
          userId: 'user-1',
          roadmapId: 'roadmap-1',
          mission: mission,
        ),
      );

      expect(result.completed, isTrue);
      expect(gateway.userId, 'user-1');
      expect(gateway.roadmapId, 'roadmap-1');
      expect(gateway.mission, same(mission));
      expect(analytics.callCount, 1);
      expect(analytics.missionId, 'mission-1');
      expect(analytics.missionType, 'roadmap');
    });

    test('nao registra analytics quando nada foi concluido', () async {
      final mission = MissionModel(
        id: 'mission-2',
        titulo: 'Treino',
        descricaoReal: 'Descricao',
        descricaoFantasia: 'Fantasia',
        dialogos: const ['Oi'],
        atributosDND: const {'Sabedoria': 1},
      );
      final gateway = _FakeMissionCompletionGateway(
        const MissionCompletionResult(
          completed: false,
          newLevel: 2,
          leveledUp: false,
        ),
      );
      final analytics = _FakeMissionAnalyticsGateway();
      final useCase = CompleteMissionUseCase(
        missionCompletionGateway: gateway,
        missionAnalyticsGateway: analytics,
      );

      final result = await useCase(
        CompleteMissionParams(
          userId: 'user-1',
          roadmapId: 'daily_missions_container',
          mission: mission,
        ),
      );

      expect(result.completed, isFalse);
      expect(analytics.callCount, 0);
    });
  });
}
