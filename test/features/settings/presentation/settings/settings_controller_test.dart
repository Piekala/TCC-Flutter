import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/data/services/player_service.dart';
import 'package:gotd/app/features/settings/presentation/settings/settings_controller.dart';

class _FakeAuthService extends AuthService {
  @override
  Stream get authStateChanges => const Stream.empty();
}

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
  });

  test('toggleDarkMode atualiza o estado observavel', () {
    final authService = _FakeAuthService();
    Get.put<AuthService>(authService);
    Get.put<PlayerService>(PlayerService());
    Get.put<AuthController>(AuthController(authService));

    final controller = SettingsController();
    controller.toggleDarkMode(true);

    expect(controller.isDarkMode.value, isTrue);
    expect(Get.isDarkMode, isTrue);

    controller.toggleDarkMode(false);

    expect(controller.isDarkMode.value, isFalse);
    expect(Get.themeMode, ThemeMode.light);
  });
}
