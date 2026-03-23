import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gotd/app/features/auth/presentation/shared/auth_theme_data.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_background.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_bottom_card.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_submit_button.dart';
import 'package:gotd/app/features/auth/presentation/shared/widgets/auth_text_field.dart';

import 'forgot_password_controller.dart';

class ForgotPasswordPage extends GetView<ForgotPasswordController> {
  const ForgotPasswordPage({super.key});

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
                icon: Icon(
                  Icons.arrow_back,
                  color: themeData.textPrimary,
                  size: 30,
                ),
                onPressed: controller.goToLogin,
              ),
            ),
          ),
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
                Text(
                  'Redefinir senha',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.ebGaramond().fontFamily,
                    color: themeData.accentColor,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Digite seu e-mail e enviaremos um link para redefinir sua senha.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: themeData.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 24),
                AuthTextField(
                  controller: controller.emailController,
                  labelText: 'E-mail',
                  textPrimary: themeData.textPrimary,
                  textSecondary: themeData.textSecondary,
                  accentColor: themeData.accentColor,
                  icon: Icons.email_outlined,
                ),
                const SizedBox(height: 24),
                Obx(
                  () => AuthSubmitButton(
                    isLoading: controller.isLoading.value,
                    onPressed: controller.sendResetLink,
                    backgroundColor: themeData.accentColor,
                    foregroundColor: themeData.buttonForegroundColor,
                    label: 'Enviar link',
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Lembrou a senha? ',
                      style: TextStyle(
                        color: themeData.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    GestureDetector(
                      onTap: controller.goToLogin,
                      child: Text(
                        'Entre aqui',
                        style: TextStyle(
                          color: themeData.accentColor,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
