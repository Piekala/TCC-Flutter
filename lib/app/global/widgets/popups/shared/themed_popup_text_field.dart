import 'package:flutter/material.dart';
import 'package:gotd/app/global/widgets/popups/shared/popup_theme_data.dart';

class ThemedPopupTextField extends StatelessWidget {
  const ThemedPopupTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.themeData,
  });

  final TextEditingController controller;
  final String hintText;
  final PopupThemeData themeData;

  @override
  Widget build(BuildContext context) {
    final focusedBorderColor = themeData.isDarkMode
        ? themeData.buttonBackgroundColor.withValues(alpha: 0.7)
        : themeData.primaryColor.withValues(alpha: 0.7);

    return Container(
      constraints: const BoxConstraints(maxWidth: 300),
      child: TextField(
        controller: controller,
        style: TextStyle(color: themeData.textColor),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: themeData.hintColor.withValues(alpha: 0.7)),
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          filled: true,
          fillColor: themeData.isDarkMode
              ? themeData.backgroundColor.withValues(alpha: 0.7)
              : Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: focusedBorderColor, width: 2),
          ),
        ),
      ),
    );
  }
}
