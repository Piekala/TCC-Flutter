import 'package:flutter/material.dart';
import 'package:gotd/app/global/widgets/popups/shared/popup_theme_data.dart';

class ThemedPopupDialog extends StatelessWidget {
  const ThemedPopupDialog({
    super.key,
    required this.themeData,
    required this.maxHeightFactor,
    required this.child,
  });

  final PopupThemeData themeData;
  final double maxHeightFactor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.of(context).size.height * maxHeightFactor;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: maxHeight,
          minWidth: double.infinity,
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: themeData.backgroundColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: themeData.borderColor,
              width: themeData.isDarkMode ? 2 : 1,
            ),
            boxShadow: themeData.isDarkMode
                ? [
                    BoxShadow(
                      color: themeData.primaryColor.withValues(alpha: 0.5),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: child,
        ),
      ),
    );
  }
}
