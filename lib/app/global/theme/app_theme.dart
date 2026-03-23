import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gotd/app/global/theme/colors/daylight_colors.dart';
import 'package:gotd/app/global/theme/colors/nocturnal_colors.dart';

class AppTheme {
  static final String _titleFontFamily = GoogleFonts.ebGaramond().fontFamily!;
  static final TextTheme _bodyTextTheme = GoogleFonts.latoTextTheme();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: DaylightColors.lilasSuave,
        onPrimary: DaylightColors.textPrimary,
        secondary: DaylightColors.azulSereno,
        onSecondary: DaylightColors.textPrimary,
        error: Colors.red.shade700,
        onError: Colors.white,
        surface: DaylightColors.brancoPerolado,
        onSurface: DaylightColors.textPrimary,
      ),
      scaffoldBackgroundColor: DaylightColors.brancoPerolado,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: DaylightColors.textPrimary),
        titleTextStyle: TextStyle(
          fontFamily: _titleFontFamily,
          color: DaylightColors.textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: DaylightColors.textPrimary,
        unselectedLabelColor: DaylightColors.textSecondary.withValues(
          alpha: 0.8,
        ),
        indicatorColor: DaylightColors.lilasSuave,
        labelStyle: TextStyle(fontWeight: FontWeight.bold),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: DaylightColors.lilasSuave,
        foregroundColor: DaylightColors.textPrimary,
      ),
      cardTheme: CardThemeData(
        elevation: 1.0,
        color: DaylightColors.brancoPerolado.withValues(alpha: 0.8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: DaylightColors.verdeNevoa, width: 1.0),
        ),
      ),
      iconTheme: IconThemeData(color: DaylightColors.textPrimary),
      textTheme: _bodyTextTheme
          .apply(
            bodyColor: DaylightColors.textPrimary,
            displayColor: DaylightColors.textPrimary,
          )
          .copyWith(
            titleLarge: _bodyTextTheme.titleLarge?.copyWith(
              fontFamily: _titleFontFamily,
            ),
            titleMedium: _bodyTextTheme.titleMedium?.copyWith(
              fontFamily: _titleFontFamily,
            ),
            bodyMedium: _bodyTextTheme.bodyMedium?.copyWith(
              color: DaylightColors.textSecondary,
            ),
          ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme(
        brightness: Brightness.dark,
        primary: NocturnalColors.azulNeon,
        onPrimary: NocturnalColors.textPrimary,
        secondary: NocturnalColors.rosaBrilhante,
        onSecondary: NocturnalColors.textPrimary,
        error: Colors.red.shade400,
        onError: Colors.black,
        surface: NocturnalColors.pretoAzulino,
        onSurface: NocturnalColors.textPrimary,
      ),
      scaffoldBackgroundColor: NocturnalColors.pretoAzulino,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: NocturnalColors.textPrimary),
        titleTextStyle: TextStyle(
          fontFamily: _titleFontFamily,
          color: NocturnalColors.textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: NocturnalColors.textPrimary,
        unselectedLabelColor: NocturnalColors.textSecondary.withValues(
          alpha: 0.7,
        ),
        indicatorColor: NocturnalColors.azulNeon,
        labelStyle: TextStyle(fontWeight: FontWeight.bold),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: NocturnalColors.rosaBrilhante,
        foregroundColor: NocturnalColors.pretoAzulino,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: NocturnalColors.pretoAzulino.withValues(alpha: 0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: NocturnalColors.roxoProfundo, width: 1.5),
        ),
      ),
      iconTheme: IconThemeData(color: NocturnalColors.textPrimary),
      textTheme: _bodyTextTheme
          .apply(
            bodyColor: NocturnalColors.textPrimary,
            displayColor: NocturnalColors.textPrimary,
          )
          .copyWith(
            titleLarge: _bodyTextTheme.titleLarge?.copyWith(
              fontFamily: _titleFontFamily,
              color: NocturnalColors.textPrimary,
            ),
            titleMedium: _bodyTextTheme.titleMedium?.copyWith(
              fontFamily: _titleFontFamily,
              color: NocturnalColors.textPrimary,
            ),
            bodyMedium: _bodyTextTheme.bodyMedium?.copyWith(
              color: NocturnalColors.textSecondary,
            ),
          ),
    );
  }
}
