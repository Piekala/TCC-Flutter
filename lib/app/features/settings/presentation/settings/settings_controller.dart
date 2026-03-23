import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';

class SettingsController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();
  final isDarkMode = Get.isDarkMode.obs;

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = Get.isDarkMode;
  }

  void logout() {
    Get.defaultDialog(
      title: 'Confirmação',
      middleText: 'Tem certeza que deseja sair?',
      onConfirm: () {
        Get.back();
        _authController.logout();
      },
      onCancel: () => Get.back(),
      textConfirm: 'Sim, sair',
      textCancel: 'Cancelar',
      confirmTextColor: Get.theme.colorScheme.onError,
      buttonColor: Get.theme.colorScheme.error,
    );
  }

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}
