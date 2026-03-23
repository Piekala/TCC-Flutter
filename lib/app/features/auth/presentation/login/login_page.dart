import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/features/auth/presentation/shared/auth_theme_data.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_background.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_bottom_card.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_divider.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_submit_button.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_switch_prompt.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_text_field.dart';

import 'login_controller.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginController>();
    final themeData = AuthThemeData.fromContext(context);

    return Scaffold(
      body: AuthBackground(
        backgroundImage: themeData.backgroundImage,
        children: [
          Align(
            alignment: const Alignment(0, -0.4),
            child: Image.asset(
              'assets/images/logos/logo.png',
              width: MediaQuery.of(context).size.width * 0.9,
              fit: BoxFit.contain,
            ),
          ),
          AuthBottomCard(
            cardColor: themeData.cardColor,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                  labelText: 'Senha',
                  textPrimary: themeData.textPrimary,
                  textSecondary: themeData.textSecondary,
                  accentColor: themeData.accentColor,
                  icon: Icons.lock_outline,
                  obscureText: true,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: controller.forgotPassword,
                    child: Text(
                      'Esqueceu a senha?',
                      style: TextStyle(
                        color: themeData.accentColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Obx(
                  () => AuthSubmitButton(
                    isLoading: controller.isLoading.value,
                    onPressed: controller.login,
                    backgroundColor: themeData.accentColor,
                    foregroundColor: themeData.buttonForegroundColor,
                    label: 'Entrar',
                  ),
                ),
                const SizedBox(height: 16),
                AuthDivider(textColor: themeData.textSecondary),
                const SizedBox(height: 16),
                AuthSwitchPrompt(
                  prefixText: 'Não possui uma conta? ',
                  actionText: 'Registre-se',
                  textColor: themeData.textSecondary,
                  accentColor: themeData.accentColor,
                  onTap: controller.goToRegister,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
