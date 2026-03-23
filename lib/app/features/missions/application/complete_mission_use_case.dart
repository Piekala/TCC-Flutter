import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/features/missions/domain/contracts/mission_completion_contracts.dart';

class CompleteMissionParams {
  const CompleteMissionParams({
    required this.userId,
    required this.roadmapId,
    required this.mission,
  });

  final String userId;
  final String roadmapId;
  final MissionModel mission;
}

/// Encapsula a conclusão de missão fora da camada de UI.
class CompleteMissionUseCase {
  CompleteMissionUseCase({
    required MissionCompletionGateway missionCompletionGateway,
    required MissionAnalyticsGateway missionAnalyticsGateway,
  })  : _missionCompletionGateway = missionCompletionGateway,
        _missionAnalyticsGateway = missionAnalyticsGateway;

  final MissionCompletionGateway _missionCompletionGateway;
  final MissionAnalyticsGateway _missionAnalyticsGateway;

  Future<MissionCompletionResult> call(CompleteMissionParams params) async {
    final result = await _missionCompletionGateway.completeMissionAndApplyRewards(
      params.userId,
      params.roadmapId,
      params.mission,
    );

    if (result.completed) {
      await _missionAnalyticsGateway.logMissionCompleted(
        params.mission.id,
        params.roadmapId == 'daily_missions_container' ? 'daily' : 'roadmap',
      );
    }

    return result;
  }
}
