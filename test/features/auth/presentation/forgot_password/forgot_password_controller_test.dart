import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/features/auth/presentation/forgot_password/forgot_password_controller.dart';

class _FakeAuthService extends AuthService {
  int resetCallCount = 0;
  String response = 'Sucesso';

  @override
  Future<String> sendPasswordResetEmail(String email) async {
    resetCallCount++;
    return response;
  }
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
  });

  test('nao chama reset quando email e invalido', () async {
    final authService = _FakeAuthService();
    Get.put<AuthService>(authService);
    final controller = ForgotPasswordController();

    controller.emailController.text = 'invalido';

    await controller.sendResetLink();

    expect(authService.resetCallCount, 0);
  });

  test('chama reset quando email e valido', () async {
    final authService = _FakeAuthService();
    Get.put<AuthService>(authService);
    final controller = ForgotPasswordController();

    controller.emailController.text = 'user@example.com';

    await controller.sendResetLink();

    expect(authService.resetCallCount, 1);
  });
}
