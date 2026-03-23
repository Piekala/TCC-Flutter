import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/models/player_stats_model.dart';
import 'package:gotd/app/data/services/player_service.dart';
import 'package:gotd/app/features/home/presentation/home/home_controller.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';

class PlayerSheetController extends GetxController {
  final PlayerService _playerService = Get.find<PlayerService>();
  final AuthController _authController = Get.find<AuthController>();

  String get userId => _authController.currentUser.value?.uid ?? '';

  final playerStats = Rxn<PlayerStatsModel>();

  Future<void> loadPlayerStats(String userId) async {
    if (this.userId.isEmpty) {
      return;
    }

    try {
      playerStats.value = await _playerService.loadPlayerStats(this.userId);
      if (playerStats.value == null) {
        UiFeedback.warning('Aviso', 'Ficha do jogador não encontrada.');
      }
    } catch (error) {
      UiFeedback.error('Erro', 'Falha ao carregar a ficha: $error');
    }
  }

  Stream<PlayerStatsModel?> streamPlayerStats(String userId) {
    if (this.userId.isEmpty) {
      return Stream.value(null);
    }
    return _playerService.streamPlayerStats(this.userId);
  }

  void changeHomePageTab(int index) {
    Get.find<HomeController>().changePage(index);
  }
}
