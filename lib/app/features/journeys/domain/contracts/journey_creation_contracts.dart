import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/roadmap_detail_model.dart';
import 'package:gotd/app/data/models/subtheme_model.dart';

abstract class JourneyGenerationGateway {
  Future<List<SubthemeModel>> generateRoadmapStructure(
    String theme,
    String objective,
  );

  Future<MissionModel> generateAppendixMission(
    String mainTheme,
    String subtheme,
    String appendix,
  );
}

abstract class JourneyPersistenceGateway {
  Future<String> addRoadmap(String userId, String title, String category);

  Future<void> updateRoadmapGenerationState(
    String userId,
    String roadmapId, {
    required String status,
    String? errorMessage,
  });

  Future<String> addMissionToRoadmap(
    String userId,
    String roadmapId,
    MissionModel mission,
  );

  Future<void> saveRoadmapDetails(
    String userId,
    String roadmapId,
    RoadmapDetailModel details,
  );
}

abstract class JourneyAnalyticsGateway {
  Future<void> logJourneyCreated(String journeyTitle);
}
