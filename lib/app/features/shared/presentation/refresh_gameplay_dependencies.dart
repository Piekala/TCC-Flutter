import 'package:get/get.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_controller.dart';
import 'package:gotd/app/features/ranking/presentation/ranking/ranking_controller.dart';

void refreshGameplayDependencies({
  bool refreshRanking = true,
  bool refreshEquipment = true,
}) {
  if (refreshRanking && Get.isRegistered<RankingController>()) {
    Get.find<RankingController>().fetchRanking();
  }

  if (refreshEquipment && Get.isRegistered<EquipmentController>()) {
    Get.find<EquipmentController>().fetchBackpackItems();
  }
}
