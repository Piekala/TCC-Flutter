import 'package:flutter/material.dart';

class EquipmentSlotMetadata {
  static const Map<String, IconData> icons = {
    'head': Icons.sports_motorsports_outlined,
    'chest': Icons.shield_outlined,
    'legs': Icons.directions_run_outlined,
    'mainHand': Icons.colorize_outlined,
    'offHand': Icons.shield,
    'accessory': Icons.star_border_outlined,
  };

  static const Map<String, String> labels = {
    'head': 'Elmo',
    'chest': 'Peitoral',
    'legs': 'Pernas',
    'mainHand': 'Principal',
    'offHand': 'Secundária',
    'accessory': 'Acessório',
  };
}
