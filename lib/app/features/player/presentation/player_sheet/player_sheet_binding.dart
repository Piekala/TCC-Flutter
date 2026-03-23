import 'package:get/get.dart';
import 'package:gotd/app/data/services/player_service.dart';

import 'player_sheet_controller.dart';

class PlayerSheetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlayerService>(() => PlayerService());
    Get.lazyPut<PlayerSheetController>(() => PlayerSheetController());
  }
}
