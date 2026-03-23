import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/npc_model.dart';
import 'package:gotd/app/data/services/firestore_service.dart';
import 'package:gotd/app/data/services/npc_service.dart';
import 'package:gotd/app/data/services/player_service.dart';
import 'package:gotd/app/features/missions/application/complete_mission_use_case.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';

class MissionDetailsController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();
  final PlayerService playerService = Get.find<PlayerService>();
  final FirestoreService firestoreService = Get.find<FirestoreService>();
  final CompleteMissionUseCase _completeMissionUseCase =
      Get.find<CompleteMissionUseCase>();
  final NpcService npcService = Get.find<NpcService>();

  late final String roadmapId;
  late final String missionId;

  final isLoading = true.obs;
  final mission = Rx<MissionModel?>(null);
  final currentNpc = Rx<NpcModel?>(null);
  final hasRequiredItem = true.obs;
  final isPreviousMissionCompleted = true.obs;
  final currentDialogueIndex = 0.obs;
  final dialogueFinished = false.obs;
  final isCompletingMission = false.obs;

  @override
  void onInit() {
    super.onInit();
    try {
      final args = Get.arguments as Map<String, dynamic>?;
      if (args == null ||
          !args.containsKey('roadmapId') ||
          !args.containsKey('missionId')) {
        throw Exception('Argumentos da missão inválidos ou ausentes.');
      }

      roadmapId = args['roadmapId'] as String;
      missionId = args['missionId'] as String;
      fetchMissionData();
    } catch (error) {
      Future.microtask(
        () => UiFeedback.error(
          'Erro',
          'Não foi possível carregar os dados iniciais da missão: $error',
        ),
      );
      isLoading(false);
      Get.back();
    }
  }

  Future<void> fetchMissionData() async {
    try {
      isLoading(true);
      final userId = _authController.currentUser.value?.uid ?? '';
      if (userId.isEmpty) {
        throw Exception('Usuário não autenticado.');
      }

      mission.value = await firestoreService.getMission(userId, roadmapId, missionId);
      currentNpc.value = npcService.getRandomNpc();

      final currentMission = mission.value;
      if (currentMission == null) {
        throw Exception('Missão não encontrada.');
      }

      await _loadRequirements(userId, currentMission);

      if (currentMission.concluida) {
        dialogueFinished.value = true;
      }
    } catch (error) {
      Future.microtask(
        () => UiFeedback.error('Erro', 'Falha ao carregar os dados da missão: $error'),
      );
      mission.value = null;
    } finally {
      isLoading(false);
    }
  }

  Future<void> _loadRequirements(
    String userId,
    MissionModel currentMission,
  ) async {
    if ((currentMission.itemRequisito ?? '').isNotEmpty) {
      hasRequiredItem.value = await playerService.hasItem(
        userId,
        currentMission.itemRequisito!,
      );
    } else {
      hasRequiredItem.value = true;
    }

    if (roadmapId != 'daily_missions_container' &&
        (currentMission.previousMissionId ?? '').isNotEmpty) {
      isPreviousMissionCompleted.value = await firestoreService.isMissionCompleted(
        userId,
        roadmapId,
        currentMission.previousMissionId!,
      );
    } else {
      isPreviousMissionCompleted.value = true;
    }
  }

  void nextDialogue() {
    final currentMission = mission.value;
    if (currentMission == null) {
      return;
    }

    if (currentDialogueIndex.value < currentMission.dialogos.length - 1) {
      currentDialogueIndex.value++;
      return;
    }

    dialogueFinished.value = true;
  }

  Future<void> completeMission() async {
    final currentMission = mission.value;
    if (isCompletingMission.value || currentMission == null) {
      return;
    }

    final userId = _authController.currentUser.value?.uid;
    if (userId == null || userId.isEmpty) {
      Future.microtask(
        () => UiFeedback.error('Erro', 'Você precisa estar logado para continuar.'),
      );
      return;
    }

    if (currentMission.concluida) {
      Future.microtask(
        () => UiFeedback.warning('Aviso', 'Esta missão já foi concluída.'),
      );
      return;
    }

    if (!hasRequiredItem.value) {
      Future.microtask(
        () => UiFeedback.warning(
          'Atenção',
          'Você não possui o item necessário para concluir esta missão.',
          backgroundColor: Colors.red.shade400,
          colorText: Colors.white,
        ),
      );
      return;
    }

    if (!isPreviousMissionCompleted.value) {
      Future.microtask(
        () => UiFeedback.warning(
          'Atenção',
          'Conclua a missão anterior para desbloquear esta etapa.',
          backgroundColor: Colors.red.shade400,
          colorText: Colors.white,
        ),
      );
      return;
    }

    try {
      isCompletingMission(true);
      UiFeedback.info(
        'Aguarde',
        'Completando a missão e aplicando as recompensas...',
      );

      final result = await _completeMissionUseCase(
        CompleteMissionParams(
          userId: userId,
          roadmapId: roadmapId,
          mission: currentMission,
        ),
      );

      if (!result.completed) {
        Future.microtask(
          () => UiFeedback.warning('Aviso', 'Esta missão já foi concluída.'),
        );
        return;
      }

      mission.update((value) {
        value?.concluida = true;
      });

      UiFeedback.success('Sucesso', "'${currentMission.titulo}' concluída.");
      Get.back();
    } catch (error) {
      Future.microtask(
        () => UiFeedback.error('Erro', 'Falha ao completar a missão: $error'),
      );
    } finally {
      isCompletingMission(false);
    }
  }
}
