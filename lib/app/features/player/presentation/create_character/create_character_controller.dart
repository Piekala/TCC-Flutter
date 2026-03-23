import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/models/player_stats_model.dart';
import 'package:gotd/app/data/services/player_service.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';
import 'package:gotd/app/routes/app_routes.dart';

class CreateCharacterController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();
  final PlayerService _playerService = Get.find<PlayerService>();

  final displayNameController = TextEditingController();
  final isLoading = false.obs;

  Future<void> createCharacter() async {
    final displayName = displayNameController.text.trim();
    final userId = _authController.currentUser.value?.uid;
    final email = _authController.currentUser.value?.email;

    if (displayName.isEmpty) {
      UiFeedback.error('Erro', 'Escolha um nome para o seu personagem.');
      return;
    }
    if (userId == null || email == null) {
      UiFeedback.error('Erro crítico', 'Usuário não autenticado.');
      return;
    }

    isLoading.value = true;

    try {
      final newSheet = PlayerStatsModel(
        displayName: displayName,
        level: 1,
        currentXp: 0,
        totalXp: 0,
        xpToNextLevel: 100,
        atributos: const {
          'Força': 10,
          'Destreza': 10,
          'Constituição': 10,
          'Inteligência': 10,
          'Sabedoria': 10,
          'Carisma': 10,
        },
        lastUpdated: Timestamp.now(),
        userId: userId,
      );

      await _playerService.createPlayerSheet(userId, newSheet);
      Get.offAllNamed(AppRoutes.HOME);
    } catch (error) {
      UiFeedback.error('Erro', 'Não foi possível criar seu personagem: $error');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    displayNameController.dispose();
    super.onClose();
  }
}
