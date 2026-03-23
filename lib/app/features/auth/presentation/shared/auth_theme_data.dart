import 'package:flutter/material.dart';
import 'package:gotd/app/global/theme/colors/daylight_colors.dart';
import 'package:gotd/app/global/theme/colors/nocturnal_colors.dart';

class AuthThemeData {
  const AuthThemeData({
    required this.isDark,
    required this.textPrimary,
    required this.textSecondary,
    required this.cardColor,
    required this.accentColor,
    required this.backgroundImage,
    required this.buttonForegroundColor,
  });

  final bool isDark;
  final Color textPrimary;
  final Color textSecondary;
  final Color cardColor;
  final Color accentColor;
  final String backgroundImage;
  final Color buttonForegroundColor;

  factory AuthThemeData.fromContext(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AuthThemeData(
      isDark: isDark,
      textPrimary: isDark ? NocturnalColors.textPrimary : DaylightColors.textPrimary,
      textSecondary: isDark ? NocturnalColors.textSecondary : DaylightColors.textSecondary,
      cardColor: isDark
          ? NocturnalColors.pretoAzulino.withValues(alpha: 0.9)
          : DaylightColors.brancoPerolado.withValues(alpha: 0.9),
      accentColor: isDark ? NocturnalColors.rosaBrilhante : DaylightColors.lilasSuave,
      backgroundImage: isDark
          ? 'assets/images/backgrounds/background_darkmode.png'
          : 'assets/images/backgrounds/background_lightmode.png',
      buttonForegroundColor: isDark ? Colors.black : Colors.white,
    );
  }
}
