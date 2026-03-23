import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/models/player_stats_model.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/data/services/player_service.dart';
import 'package:gotd/app/features/player/presentation/create_character/create_character_controller.dart';

class _FakeAuthService extends AuthService {
  @override
  Stream get authStateChanges => const Stream.empty();
}

class _FakePlayerService extends PlayerService {
  int createPlayerSheetCallCount = 0;

  @override
  Future<void> createPlayerSheet(String userId, PlayerStatsModel newSheet) async {
    createPlayerSheetCallCount++;
  }
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
  });

  test('nao cria ficha quando nome do personagem esta vazio', () async {
    final authService = _FakeAuthService();
    Get.put<AuthService>(authService);
    Get.put<PlayerService>(_FakePlayerService());
    Get.put<AuthController>(AuthController(authService));

    final playerService = Get.find<PlayerService>() as _FakePlayerService;
    final controller = CreateCharacterController();
    controller.displayNameController.text = '';

    await controller.createCharacter();

    expect(playerService.createPlayerSheetCallCount, 0);
  });
}
