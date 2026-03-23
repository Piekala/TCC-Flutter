import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/roadmap_detail_model.dart';
import 'package:gotd/app/data/models/roadmap_model.dart';
import 'package:gotd/app/data/models/subtheme_model.dart';
import 'package:gotd/app/data/services/firestore_service.dart';
import 'package:gotd/app/features/journeys/application/group_missions_by_subtheme.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';
import 'package:gotd/app/routes/app_routes.dart';

class RoadmapDetailsController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();
  final FirestoreService firestoreService = Get.find<FirestoreService>();

  late final String roadmapId;

  final isLoading = true.obs;
  final roadmap = Rx<RoadmapModel?>(null);
  final roadmapDetails = Rx<RoadmapDetailModel?>(null);
  final missions = <MissionModel>[].obs;
  final progress = 0.0.obs;

  String get _userId => _authController.currentUser.value?.uid ?? '';

  @override
  void onInit() {
    super.onInit();
    roadmapId = Get.arguments as String;
    getRoadmapInfo();
  }

  Future<void> getRoadmapInfo() async {
    if (_userId.isEmpty) {
      UiFeedback.error('Erro', 'Usuário não autenticado.');
      return;
    }

    try {
      isLoading(true);

      roadmap.value = await firestoreService.getRoadmap(_userId, roadmapId);
      if (roadmap.value == null) {
        throw Exception('Jornada principal não encontrada.');
      }

      roadmapDetails.value = await firestoreService.getRoadmapDetails(
        _userId,
        roadmapId,
      );
      if (roadmapDetails.value == null) {
        throw Exception('Detalhes da jornada não encontrados.');
      }

      missions.value = await firestoreService.getRoadmapMissions(
        _userId,
        roadmapId,
      );
      _calculateProgress();
    } catch (error) {
      UiFeedback.error(
        'Erro',
        'Falha ao carregar as informações da jornada: $error',
      );
    } finally {
      isLoading(false);
    }
  }

  void _calculateProgress() {
    if (missions.isEmpty) {
      progress.value = 0.0;
      return;
    }

    final completedMissions = missions.where((mission) => mission.concluida).length;
    progress.value = completedMissions / missions.length;
  }

  MissionModel? getMissionById(String missionId) {
    try {
      return missions.firstWhere((mission) => mission.id == missionId);
    } catch (_) {
      return null;
    }
  }

  void onMissionTapped(String missionId) {
    Get.toNamed(
      AppRoutes.MISSION_DETAILS,
      arguments: {
        'roadmapId': roadmapId,
        'missionId': missionId,
      },
    )?.then((_) => getRoadmapInfo());
  }

  Map<SubthemeModel, List<MissionModel>> getSubthemesWithMissions() {
    return groupMissionsBySubtheme(roadmapDetails.value, missions);
  }
}
