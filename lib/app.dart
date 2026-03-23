import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/bindings/initial_binding.dart';
import 'package:gotd/app/core/splash_page.dart';

import './app/global/theme/app_theme.dart';
import './app/routes/app_pages.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GOTD App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialBinding: InitialBinding(),
      home: SplashPage(),
      getPages: AppPages.pages,
    );
  }
}
