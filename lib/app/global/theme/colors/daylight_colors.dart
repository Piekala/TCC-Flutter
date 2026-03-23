import 'package:flutter/material.dart';

/// Tema claro — Daylight Blossom 
class DaylightColors {
  static const Color rosaPastel = Color(0xFFFAD4E3);
  static const Color verdeNevoa = Color(0xFFB8E0D2);
  static const Color brancoPerolado = Color(0xFFF7F9FB);
  static const Color lilasSuave = Color.fromARGB(255, 159, 121, 255);
  static const Color azulSereno = Color(0xFFA7C4F2);

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [brancoPerolado, rosaPastel],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Color textPrimary = Color(0xFF3D1E5F);
  static const Color textSecondary = Color(0xFF5A6B7A);
}
