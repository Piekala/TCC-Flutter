import 'package:flutter/material.dart';

class AuthBottomCard extends StatelessWidget {
  const AuthBottomCard({
    super.key,
    required this.cardColor,
    required this.child,
  });

  final Color cardColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24).copyWith(top: 16, bottom: 24),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SingleChildScrollView(child: child),
      ),
    );
  }
}
