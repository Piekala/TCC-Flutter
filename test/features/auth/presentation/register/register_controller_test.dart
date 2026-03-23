import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/features/auth/presentation/register/register_controller.dart';

class _FakeAuthService extends AuthService {
  int registerCallCount = 0;

  @override
  Future register(String email, String password) async {
    registerCallCount++;
    return null;
  }
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
  });

  test('nao chama register quando senhas nao coincidem', () async {
    final authService = _FakeAuthService();
    Get.put<AuthService>(authService);
    final controller = RegisterController();

    controller.emailController.text = 'user@example.com';
    controller.passwordController.text = '123456';
    controller.confirmPasswordController.text = 'abcdef';

    await controller.register();

    expect(authService.registerCallCount, 0);
  });
}
