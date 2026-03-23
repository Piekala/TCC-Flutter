import 'package:get/get.dart';
import 'package:gotd/app/features/auth/presentation/forgot_password/forgot_password_binding.dart';
import 'package:gotd/app/features/auth/presentation/forgot_password/forgot_password_page.dart';
import 'package:gotd/app/features/auth/presentation/login/login_binding.dart';
import 'package:gotd/app/features/auth/presentation/login/login_page.dart';
import 'package:gotd/app/features/auth/presentation/register/register_binding.dart';
import 'package:gotd/app/features/auth/presentation/register/register_page.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_binding.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_page.dart';
import 'package:gotd/app/features/home/presentation/home/home_binding.dart';
import 'package:gotd/app/features/home/presentation/home/home_page.dart';
import 'package:gotd/app/features/journeys/presentation/roadmap_details/roadmap_details_binding.dart';
import 'package:gotd/app/features/journeys/presentation/roadmap_details/roadmap_details_page.dart';
import 'package:gotd/app/features/missions/presentation/mission_details/mission_details_binding.dart';
import 'package:gotd/app/features/missions/presentation/mission_details/mission_details_page.dart';
import 'package:gotd/app/features/player/presentation/create_character/create_character_binding.dart';
import 'package:gotd/app/features/player/presentation/create_character/create_character_page.dart';
import 'package:gotd/app/features/ranking/presentation/ranking/ranking_binding.dart';
import 'package:gotd/app/features/ranking/presentation/ranking/ranking_page.dart';
import 'package:gotd/app/features/settings/presentation/settings/settings_binding.dart';
import 'package:gotd/app/features/settings/presentation/settings/settings_page.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.SETTINGS,
      page: () => const SettingsPage(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.REGISTER,
      page: () => const RegisterPage(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.ROADMAP_DETAILS,
      page: () => const RoadmapDetailsPage(),
      binding: RoadmapDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.RANKING,
      page: () => const RankingPage(),
      binding: RankingBinding(),
    ),
    GetPage(
      name: AppRoutes.FORGOT_PASSWORD,
      page: () => const ForgotPasswordPage(),
      binding: ForgotPasswordBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.MISSION_DETAILS,
      page: () => const MissionDetailsPage(),
      binding: MissionDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.CREATE_CHARACTER,
      page: () => const CreateCharacterPage(),
      binding: CreateCharacterBinding(),
    ),
    GetPage(
      name: AppRoutes.EQUIPMENT,
      page: () => EquipmentPage(),
      binding: EquipmentBinding(),
    ),
  ];
}
