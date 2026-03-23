import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/data/services/firestore_service.dart';
import 'package:gotd/app/data/services/player_service.dart';
import 'package:gotd/app/features/home/presentation/home/home_controller.dart';
import 'package:gotd/app/features/player/presentation/player_sheet/player_sheet_controller.dart';

class _FakeAuthService extends AuthService {
  @override
  Stream get authStateChanges => const Stream.empty();
}

class _FakePlayerService extends PlayerService {}

class _FakeFirestoreService extends FirestoreService {
  @override
  Future<void> resetDailyMissions(String userId) async {}
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
  });

  test('streamPlayerStats retorna null quando usuario nao esta autenticado', () async {
    final authService = _FakeAuthService();
    Get.put<PlayerService>(_FakePlayerService());
    Get.put<AuthService>(authService);
    Get.put<AuthController>(AuthController(authService));
    Get.put<FirestoreService>(_FakeFirestoreService());
    Get.put<HomeController>(HomeController());

    final controller = PlayerSheetController();

    expect(await controller.streamPlayerStats('').first, isNull);
  });

  test('changeHomePageTab delega a mudanca para HomeController', () {
    final authService = _FakeAuthService();
    Get.put<PlayerService>(_FakePlayerService());
    Get.put<AuthService>(authService);
    Get.put<AuthController>(AuthController(authService));
    Get.put<FirestoreService>(_FakeFirestoreService());
    final homeController = HomeController();
    Get.put<HomeController>(homeController);

    final controller = PlayerSheetController();
    controller.changeHomePageTab(2);

    expect(homeController.currentIndex.value, 2);
  });
}
