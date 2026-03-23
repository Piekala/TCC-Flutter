import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/services/auth_service.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';
import 'package:gotd/app/routes/app_routes.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;

  final AuthService _authService = Get.find<AuthService>();

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      UiFeedback.error('Erro', 'Preencha todos os campos.');
      return;
    }

    isLoading.value = true;
    final User? user = await _authService.login(email, password);
    isLoading.value = false;

    if (user != null) {
      UiFeedback.success('Sucesso', 'Login realizado com sucesso.');
      return;
    }

    UiFeedback.error('Erro', 'E-mail ou senha inválidos.');
  }

  void forgotPassword() {
    Get.toNamed(AppRoutes.FORGOT_PASSWORD);
  }

  void goToRegister() {
    Get.toNamed(AppRoutes.REGISTER);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
