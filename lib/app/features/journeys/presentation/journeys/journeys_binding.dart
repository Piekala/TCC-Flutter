import 'package:get/get.dart';
import 'journeys_controller.dart';

class JourneysBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JourneysController>(() => JourneysController());
  }
}
