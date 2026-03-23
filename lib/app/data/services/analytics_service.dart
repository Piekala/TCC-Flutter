import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:gotd/app/features/journeys/domain/contracts/journey_creation_contracts.dart';
import 'package:gotd/app/features/missions/domain/contracts/mission_completion_contracts.dart';

class AnalyticsService
    implements JourneyAnalyticsGateway, MissionAnalyticsGateway {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  @override
  Future<void> logJourneyCreated(String journeyTitle) async {
    await _analytics.logEvent(
      name: 'journey_created',
      parameters: {
        'title_length': journeyTitle.length,
      },
    );
  }

  Future<void> logDailyCreated(String dailyName) async {
    await _analytics.logEvent(
      name: 'daily_created',
      parameters: {
        'name_length': dailyName.length,
      },
    );
  }

  @override
  Future<void> logMissionCompleted(String missionId, String missionType) async {
    await _analytics.logEvent(
      name: 'mission_completed',
      parameters: {
        'mission_id': missionId,
        'type': missionType,
      },
    );
  }

  Future<void> logItemGenerated(String itemName) async {
    await _analytics.logEvent(
      name: 'item_generated',
      parameters: {
        'item_name': itemName,
      },
    );
  }
}
