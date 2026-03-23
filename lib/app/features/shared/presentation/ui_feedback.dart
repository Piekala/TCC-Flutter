import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UiFeedback {
  const UiFeedback._();

  static const SnackPosition _position = SnackPosition.BOTTOM;
  static const EdgeInsets _margin = EdgeInsets.all(16);
  static const double _borderRadius = 12;

  static void success(
    String title,
    String message, {
    Duration? duration,
  }) {
    _show(
      title,
      message,
      duration: duration,
      backgroundColor: const Color(0xFF2E7D32),
      colorText: Colors.white,
      icon: const Icon(Icons.check_circle_outline, color: Colors.white),
    );
  }

  static void error(
    String title,
    String message, {
    Duration? duration,
  }) {
    _show(
      title,
      message,
      duration: duration,
      backgroundColor: const Color(0xFFC62828),
      colorText: Colors.white,
      icon: const Icon(Icons.error_outline, color: Colors.white),
    );
  }

  static void warning(
    String title,
    String message, {
    Duration? duration,
    Color? backgroundColor,
    Color? colorText,
  }) {
    _show(
      title,
      message,
      duration: duration,
      backgroundColor: backgroundColor ?? const Color(0xFFEF6C00),
      colorText: colorText ?? Colors.white,
      icon: Icon(
        Icons.warning_amber_rounded,
        color: colorText ?? Colors.white,
      ),
    );
  }

  static void info(
    String title,
    String message, {
    Duration? duration,
  }) {
    _show(
      title,
      message,
      duration: duration,
      backgroundColor: const Color(0xFF1565C0),
      colorText: Colors.white,
      icon: const Icon(Icons.info_outline, color: Colors.white),
    );
  }

  static void _show(
    String title,
    String message, {
    Duration? duration,
    required Color backgroundColor,
    required Color colorText,
    required Widget icon,
  }) {
    Get.closeAllSnackbars();
    Get.snackbar(
      title,
      message,
      snackPosition: _position,
      margin: _margin,
      borderRadius: _borderRadius,
      duration: duration,
      backgroundColor: backgroundColor,
      colorText: colorText,
      icon: icon,
      shouldIconPulse: false,
      isDismissible: true,
    );
  }
}
