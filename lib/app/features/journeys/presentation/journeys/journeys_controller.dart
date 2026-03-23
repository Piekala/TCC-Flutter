import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/models/roadmap_model.dart';
import 'package:gotd/app/data/services/firestore_service.dart';
import 'package:gotd/app/features/journeys/application/create_journey_use_case.dart';
import 'package:gotd/app/features/journeys/application/normalize_journey_submission.dart';
import 'package:gotd/app/features/shared/presentation/refresh_gameplay_dependencies.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';
import 'package:gotd/app/routes/app_routes.dart';

class JourneysController extends GetxController {
  final FirestoreService firestoreService = Get.find<FirestoreService>();
  final CreateJourneyUseCase _createJourneyUseCase =
      Get.find<CreateJourneyUseCase>();
  final AuthController _authController = Get.find<AuthController>();

  final isLoadingJornadas = false.obs;
  final jornadasList = <RoadmapModel>[].obs;

  String get _userId => _authController.currentUser.value?.uid ?? '';

  @override
  void onInit() {
    super.onInit();
    fetchJornadas();
  }

  Future<void> fetchJornadas() async {
    if (_userId.isEmpty) {
      return;
    }

    try {
      isLoadingJornadas(true);
      jornadasList.value = await firestoreService.getRoadmaps(_userId);
    } catch (_) {
      UiFeedback.error('Erro', 'Falha ao buscar suas jornadas.');
    } finally {
      isLoadingJornadas(false);
    }
  }

  void onJornadaTapped(RoadmapModel roadmap) {
    if (roadmap.generationStatus == 'generating') {
      UiFeedback.info(
        'Aguarde',
        'Esta jornada ainda está sendo gerada. Tente novamente em instantes.',
      );
      return;
    }

    Get.toNamed(AppRoutes.ROADMAP_DETAILS, arguments: roadmap.id)?.then((_) {
      fetchJornadas();
      refreshGameplayDependencies(refreshRanking: false);
    });
  }

  Future<void> submitNewEvolutionary(String title, String category) async {
    if (_userId.isEmpty) {
      UiFeedback.error('Erro', 'Usuário não encontrado. Tente entrar novamente.');
      return;
    }

    final normalizedInput = normalizeJourneySubmission(
      title: title,
      category: category,
    );
    if (normalizedInput == null) {
      UiFeedback.warning('Atenção', 'O tema da jornada não pode estar vazio.');
      return;
    }

    try {
      Get.back();
      UiFeedback.info(
        'Aguarde',
        'Criando sua nova jornada. Isso pode levar alguns segundos.',
        duration: const Duration(seconds: 5),
      );

      await _createJourneyUseCase(
        CreateJourneyParams(
          userId: _userId,
          tema: normalizedInput.title,
          descricao: normalizedInput.category,
        ),
      );

      UiFeedback.success(
        'Sucesso',
        "A jornada '${normalizedInput.title}' foi criada com sucesso.",
        duration: const Duration(seconds: 5),
      );
      await fetchJornadas();
    } catch (error) {
      UiFeedback.error(
        'Erro',
        'Falha ao criar a jornada. A operação foi cancelada: $error',
        duration: const Duration(seconds: 8),
      );
    }
  }
}
