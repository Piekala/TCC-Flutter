import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';

class ForgotPasswordController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  final emailController = TextEditingController();
  final isLoading = false.obs;

  Future<void> sendResetLink() async {
    final email = emailController.text.trim();

    if (email.isEmpty || !GetUtils.isEmail(email)) {
      UiFeedback.warning(
        'E-mail inválido',
        'Informe um endereço de e-mail válido.',
      );
      return;
    }

    isLoading.value = true;
    final result = await _authService.sendPasswordResetEmail(email);
    isLoading.value = false;

    if (result == 'Sucesso') {
      UiFeedback.success(
        'Link enviado',
        'Verifique sua caixa de entrada e a pasta de spam.',
      );
      Get.back();
      return;
    }

    UiFeedback.error('Erro', result);
  }

  void goToLogin() {
    Get.back();
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
