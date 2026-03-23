import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gotd/app/features/auth/presentation/shared/auth_theme_data.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_background.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_bottom_card.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_divider.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_submit_button.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_switch_prompt.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_text_field.dart';

import 'register_controller.dart';

class RegisterPage extends GetView<RegisterController> {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeData = AuthThemeData.fromContext(context);

    return Scaffold(
      body: AuthBackground(
        backgroundImage: themeData.backgroundImage,
        children: [
          Positioned(
            top: 40,
            left: 10,
            child: SafeArea(
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: themeData.textPrimary, size: 30),
                onPressed: controller.goToLogin,
              ),
            ),
          ),
          AuthBottomCard(
            cardColor: themeData.cardColor,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Criar Conta',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.ebGaramond().fontFamily,
                    color: themeData.accentColor,
                  ),
                ),
                const SizedBox(height: 24),
                AuthTextField(
                  controller: controller.emailController,
                  labelText: 'E-mail',
                  textPrimary: themeData.textPrimary,
                  textSecondary: themeData.textSecondary,
                  accentColor: themeData.accentColor,
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 16),
                AuthTextField(
                  controller: controller.passwordController,
                  labelText: 'Senha (mín. 6 caracteres)',
                  textPrimary: themeData.textPrimary,
                  textSecondary: themeData.textSecondary,
                  accentColor: themeData.accentColor,
                  icon: Icons.lock_outline,
                  obscureText: true,
                ),
                const SizedBox(height: 16),
                AuthTextField(
                  controller: controller.confirmPasswordController,
                  labelText: 'Confirmar Senha',
                  textPrimary: themeData.textPrimary,
                  textSecondary: themeData.textSecondary,
                  accentColor: themeData.accentColor,
                  icon: Icons.lock_outline,
                  obscureText: true,
                ),
                const SizedBox(height: 24),
                Obx(
                  () => AuthSubmitButton(
                    isLoading: controller.isLoading.value,
                    onPressed: controller.register,
                    backgroundColor: themeData.accentColor,
                    foregroundColor: themeData.buttonForegroundColor,
                    label: 'Registrar',
                  ),
                ),
                const SizedBox(height: 16),
                AuthDivider(textColor: themeData.textSecondary),
                const SizedBox(height: 16),
                AuthSwitchPrompt(
                  prefixText: 'Já possui uma conta? ',
                  actionText: 'Entre aqui',
                  textColor: themeData.textSecondary,
                  accentColor: themeData.accentColor,
                  onTap: controller.goToLogin,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
