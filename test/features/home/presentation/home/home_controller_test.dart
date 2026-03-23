import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/data/services/firestore_service.dart';
import 'package:gotd/app/data/services/player_service.dart';
import 'package:gotd/app/features/home/presentation/home/home_controller.dart';

class _FakeAuthService extends AuthService {
  @override
  Stream get authStateChanges => const Stream.empty();
}

class _FakeFirestoreService extends FirestoreService {
  int resetDailyMissionsCallCount = 0;

  @override
  Future<void> resetDailyMissions(String userId) async {
    resetDailyMissionsCallCount++;
  }
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
  });

  test('changePage atualiza o indice atual', () {
    final authService = _FakeAuthService();
    Get.put<AuthService>(authService);
    Get.put<PlayerService>(PlayerService());
    Get.put<AuthController>(AuthController(authService));
    Get.put<FirestoreService>(_FakeFirestoreService());

    final controller = HomeController();
    controller.changePage(3);

    expect(controller.currentIndex.value, 3);
  });
}
