import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/services/analytics_service.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/data/services/firestore_service.dart';
import 'package:gotd/app/data/services/gemini_service.dart';
import 'package:gotd/app/data/services/npc_service.dart';
import 'package:gotd/app/data/services/player_service.dart';
import 'package:gotd/app/features/journeys/application/create_journey_use_case.dart';
import 'package:gotd/app/features/missions/application/complete_mission_use_case.dart';
import 'package:gotd/app/features/ranking/presentation/ranking/ranking_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    _registerCoreServices();
    _registerCoreControllers();
    _registerUseCases();
  }

  void _registerCoreServices() {
    if (!Get.isRegistered<AuthService>()) {
      Get.put<AuthService>(AuthService());
    }
    if (!Get.isRegistered<FirestoreService>()) {
      Get.put<FirestoreService>(FirestoreService());
    }
    if (!Get.isRegistered<AnalyticsService>()) {
      Get.put<AnalyticsService>(AnalyticsService());
    }
    if (!Get.isRegistered<PlayerService>()) {
      Get.put<PlayerService>(PlayerService());
    }
    if (!Get.isRegistered<GeminiService>()) {
      Get.lazyPut<GeminiService>(() => GeminiService(), fenix: true);
    }
    if (!Get.isRegistered<NpcService>()) {
      Get.put<NpcService>(NpcService());
    }
  }

  void _registerCoreControllers() {
    if (!Get.isRegistered<AuthController>()) {
      Get.put<AuthController>(AuthController(Get.find<AuthService>()));
    }
    if (!Get.isRegistered<RankingController>()) {
      Get.put<RankingController>(RankingController());
    }
  }

  void _registerUseCases() {
    if (!Get.isRegistered<CompleteMissionUseCase>()) {
      Get.put<CompleteMissionUseCase>(
        CompleteMissionUseCase(
          missionCompletionGateway: Get.find<FirestoreService>(),
          missionAnalyticsGateway: Get.find<AnalyticsService>(),
        ),
      );
    }

    if (!Get.isRegistered<CreateJourneyUseCase>()) {
      Get.put<CreateJourneyUseCase>(
        CreateJourneyUseCase(
          journeyPersistenceGateway: Get.find<FirestoreService>(),
          journeyGenerationGateway: Get.find<GeminiService>(),
          journeyAnalyticsGateway: Get.find<AnalyticsService>(),
        ),
      );
    }
  }
}
