import 'package:get/get.dart';
import 'package:gotd/app/data/services/firestore_service.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_binding.dart';
import 'package:gotd/app/features/journeys/presentation/journeys/journeys_binding.dart';
import 'package:gotd/app/features/missions/presentation/daily/daily_binding.dart';
import 'package:gotd/app/features/player/presentation/player_sheet/player_sheet_binding.dart';
import 'package:gotd/app/features/settings/presentation/settings/settings_binding.dart';
import 'home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FirestoreService>(() => FirestoreService());
    Get.lazyPut<HomeController>(() => HomeController());

    JourneysBinding().dependencies();
    DailyBinding().dependencies();
    PlayerSheetBinding().dependencies();
    SettingsBinding().dependencies();
    EquipmentBinding().dependencies();
  }
}
