import 'package:flutter/material.dart';
import 'package:gotd/app/global/theme/colors/daylight_colors.dart';
import 'package:gotd/app/global/theme/colors/nocturnal_colors.dart';

class PopupThemeData {
  const PopupThemeData({
    required this.isDarkMode,
    required this.primaryColor,
    required this.backgroundColor,
    required this.textColor,
    required this.hintColor,
    required this.borderColor,
    required this.buttonBackgroundColor,
    required this.buttonTextColor,
  });

  final bool isDarkMode;
  final Color primaryColor;
  final Color backgroundColor;
  final Color textColor;
  final Color hintColor;
  final Color borderColor;
  final Color buttonBackgroundColor;
  final Color buttonTextColor;

  factory PopupThemeData.fromContext(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return PopupThemeData(
      isDarkMode: isDarkMode,
      primaryColor: isDarkMode ? NocturnalColors.azulNeon : DaylightColors.lilasSuave,
      backgroundColor:
          isDarkMode ? NocturnalColors.pretoAzulino : DaylightColors.brancoPerolado,
      textColor: isDarkMode ? NocturnalColors.textPrimary : DaylightColors.textPrimary,
      hintColor: isDarkMode ? NocturnalColors.textSecondary : DaylightColors.textSecondary,
      borderColor: isDarkMode ? NocturnalColors.roxoProfundo : DaylightColors.verdeNevoa,
      buttonBackgroundColor:
          isDarkMode ? NocturnalColors.rosaBrilhante : DaylightColors.lilasSuave,
      buttonTextColor: isDarkMode ? Colors.black : Colors.white,
    );
  }
}
