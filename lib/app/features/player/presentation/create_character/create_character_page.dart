import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/global/theme/colors/daylight_colors.dart';
import 'package:gotd/app/global/theme/colors/nocturnal_colors.dart';
import 'create_character_controller.dart';

class CreateCharacterPage extends GetView<CreateCharacterController> {
  const CreateCharacterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? NocturnalColors.textPrimary : DaylightColors.textPrimary;
    final textSecondary =
        isDark ? NocturnalColors.textSecondary : DaylightColors.textSecondary;
    final cardColor = isDark
        ? NocturnalColors.pretoAzulino.withValues(alpha: 0.9)
        : DaylightColors.brancoPerolado.withValues(alpha: 0.9);
    final accentColor =
        isDark ? NocturnalColors.rosaBrilhante : DaylightColors.lilasSuave;
    final backgroundImage = isDark
        ? 'assets/images/backgrounds/background_darkmode.png'
        : 'assets/images/backgrounds/background_lightmode.png';

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              backgroundImage,
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: const Alignment(0.0, -0.4),
            child: Image.asset(
              'assets/images/logos/logo.png',
              width: screenWidth * 0.9,
              fit: BoxFit.contain,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24)
                  .copyWith(top: 16, bottom: 24),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Crie seu Personagem',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Escolha o nome do seu aventureiro para iniciar sua jornada.',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: textSecondary),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: controller.displayNameController,
                      style: TextStyle(color: textPrimary, fontSize: 16),
                      decoration: InputDecoration(
                        labelText: 'Nome do Personagem',
                        labelStyle: TextStyle(color: textSecondary),
                        prefixIcon: Icon(Icons.person_search, color: accentColor),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: textSecondary.withValues(alpha: 0.3),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: accentColor,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Obx(
                      () => ElevatedButton(
                        onPressed: controller.isLoading.value
                            ? null
                            : controller.createCharacter,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accentColor,
                          foregroundColor: isDark ? Colors.black : Colors.white,
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: controller.isLoading.value
                            ? const CircularProgressIndicator(color: Colors.white)
                            : Text(
                                'Iniciar Jornada',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: isDark ? Colors.black : Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
