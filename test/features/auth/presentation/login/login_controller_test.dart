import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/features/auth/presentation/login/login_controller.dart';

class _FakeAuthService extends AuthService {
  int loginCallCount = 0;
  int registerCallCount = 0;

  @override
  Future login(String email, String password) async {
    loginCallCount++;
    return null;
  }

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

  test('nao chama login quando email ou senha estao vazios', () async {
    final authService = _FakeAuthService();
    Get.put<AuthService>(authService);
    final controller = LoginController();

    controller.emailController.text = '';
    controller.passwordController.text = '';

    await controller.login();

    expect(authService.loginCallCount, 0);
  });
}
