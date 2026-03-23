import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';

class RegisterController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final isLoading = false.obs;

  Future<void> register() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      UiFeedback.error('Erro', 'Preencha todos os campos.');
      return;
    }

    if (password != confirmPassword) {
      UiFeedback.error('Erro', 'As senhas não coincidem.');
      return;
    }

    if (password.length < 6) {
      UiFeedback.warning(
        'Atenção',
        'A senha deve ter no mínimo 6 caracteres.',
      );
      return;
    }

    isLoading.value = true;
    final user = await _authService.register(email, password);
    isLoading.value = false;

    if (user == null) {
      UiFeedback.error(
        'Erro no registro',
        'Não foi possível criar a conta. O e-mail pode já estar em uso.',
      );
    }
  }

  void goToLogin() {
    Get.back();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
