import 'package:gotd/app/data/models/mission_model.dart';

class MissionCompletionResult {
  const MissionCompletionResult({
    required this.completed,
    required this.newLevel,
    required this.leveledUp,
    this.grantedItemId,
  });

  final bool completed;
  final int newLevel;
  final bool leveledUp;
  final String? grantedItemId;
}

abstract class MissionCompletionGateway {
  Future<MissionCompletionResult> completeMissionAndApplyRewards(
    String userId,
    String roadmapId,
    MissionModel mission,
  );
}

abstract class MissionAnalyticsGateway {
  Future<void> logMissionCompleted(String missionId, String missionType);
}
