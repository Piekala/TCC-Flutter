import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/features/auth/presentation/login/login_page.dart';
import 'package:gotd/app/features/home/presentation/home/home_page.dart';

class AuthWrapper extends GetView<AuthController> {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.currentUser.value != null) {
        return HomePage();
      }

      return const LoginView();
    });
  }
}
