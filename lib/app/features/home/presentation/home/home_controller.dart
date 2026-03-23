import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/services/firestore_service.dart';

class HomeController extends GetxController {
  final currentIndex = 0.obs;

  final AuthController _authController = Get.find<AuthController>();
  final FirestoreService _firestore = Get.find<FirestoreService>();

  String get userId => _authController.currentUser.value?.uid ?? '';

  @override
  void onInit() {
    super.onInit();

    _resetDailyMissionsIfNeeded(userId);
    ever(_authController.currentUser, (user) {
      _resetDailyMissionsIfNeeded(user?.uid ?? '');
    });
  }

  Future<void> _resetDailyMissionsIfNeeded(String userId) async {
    if (userId.isEmpty) {
      return;
    }

    await _firestore.resetDailyMissions(userId);
  }

  void changePage(int index) {
    currentIndex.value = index;
  }
}
