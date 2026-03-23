import 'package:flutter/material.dart';

/// Tema escuro — Nocturnal Bloom 
class NocturnalColors {
  static const Color azulNeon = Color(0xFF5A6BFF);
  static const Color roxoProfundo = Color(0xFF3D1E5F);
  static const Color rosaBrilhante = Color(0xFFE56FFF);
  static const Color azulCeleste = Color(0xFF7FFFE0);
  static const Color pretoAzulino = Color(0xFF0E1026);

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [pretoAzulino, roxoProfundo],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFE5E5F7);
}
