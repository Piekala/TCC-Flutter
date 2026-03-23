import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/services/firestore_service.dart';
import 'package:gotd/app/data/services/gemini_service.dart';
import 'package:gotd/app/features/missions/application/normalize_daily_submission.dart';
import 'package:gotd/app/features/shared/presentation/refresh_gameplay_dependencies.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';
import 'package:gotd/app/routes/app_routes.dart';

class DailyController extends GetxController {
  final FirestoreService firestoreService = Get.find<FirestoreService>();
  final GeminiService geminiService = Get.find<GeminiService>();
  final AuthController _authController = Get.find<AuthController>();

  final isLoading = true.obs;
  final dailyMissionsList = <MissionModel>[].obs;

  String get _userId => _authController.currentUser.value?.uid ?? '';

  @override
  void onInit() {
    super.onInit();
    fetchDailyMissions();
  }

  Future<void> fetchDailyMissions() async {
    if (_userId.isEmpty) {
      return;
    }

    try {
      isLoading(true);
      dailyMissionsList.value = await firestoreService.getDailyMissions(_userId);
    } catch (_) {
      UiFeedback.error('Erro', 'Não foi possível carregar suas missões diárias.');
    } finally {
      isLoading(false);
    }
  }

  void onDiariaTapped(MissionModel mission) {
    Get.toNamed(AppRoutes.MISSION_DETAILS, arguments: {
      'roadmapId': 'daily_missions_container',
      'missionId': mission.id,
    })?.then((_) {
      fetchDailyMissions();
      refreshGameplayDependencies();
    });
  }

  Future<void> submitNewRecurrent(String name) async {
    final normalizedName = normalizeDailySubmission(name);
    if (_userId.isEmpty) {
      UiFeedback.error('Erro', 'Usuário não encontrado. Tente entrar novamente.');
      return;
    }
    if (normalizedName == null) {
      UiFeedback.warning('Atenção', 'Informe um nome para criar a missão diária.');
      return;
    }

    try {
      Get.back();
      UiFeedback.info(
        'Aguarde',
        "Criando sua diária '$normalizedName'...",
        duration: const Duration(seconds: 3),
      );

      final generatedMission = await geminiService.generateDailyMission(
        normalizedName,
      );
      await firestoreService.addDailyMission(_userId, generatedMission);

      UiFeedback.success(
        'Sucesso',
        "Missão diária de '$normalizedName' criada com sucesso.",
        duration: const Duration(seconds: 3),
      );

      await fetchDailyMissions();
    } catch (error) {
      UiFeedback.error('Erro', 'Falha ao gerar a missão diária: $error');
    }
  }
}
