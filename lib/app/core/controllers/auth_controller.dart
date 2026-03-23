import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/data/services/player_service.dart';
import 'package:gotd/app/routes/app_routes.dart';

class AuthController extends GetxController {
  AuthController(this.authService);

  final AuthService authService;
  final PlayerService _playerService = Get.find<PlayerService>();

  final Rxn<User> currentUser = Rxn<User>();

  @override
  void onInit() {
    super.onInit();
    currentUser.bindStream(authService.authStateChanges);

    // Mantém o roteamento principal centralizado na mudança de autenticação.
    ever(currentUser, (User? user) async {
      if (user == null) {
        Get.offAllNamed(AppRoutes.LOGIN);
        return;
      }

      final sheetExists = await _playerService.doesPlayerSheetExist(user.uid);
      if (sheetExists) {
        Get.offAllNamed(AppRoutes.HOME);
      } else {
        Get.offAllNamed(AppRoutes.CREATE_CHARACTER);
      }
    });
  }

  Future<User?> login(String email, String password) async {
    return authService.login(email, password);
  }

  Future<User?> register(String email, String password) async {
    return authService.register(email, password);
  }

  Future<void> logout() async {
    await authService.logout();
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await authService.sendPasswordResetEmail(email);
  }
}
