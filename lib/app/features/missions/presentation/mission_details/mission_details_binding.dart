import 'package:get/get.dart';

import 'mission_details_controller.dart';

class MissionDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MissionDetailsController>(() => MissionDetailsController());
  }
}
