import 'package:get/get.dart';

import 'roadmap_details_controller.dart';

class RoadmapDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoadmapDetailsController>(() => RoadmapDetailsController());
  }
}
