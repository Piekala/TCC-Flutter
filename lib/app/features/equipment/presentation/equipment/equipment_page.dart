import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/widgets/backpack_filters_section.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/widgets/backpack_inventory_grid.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/widgets/equipment_slots_section.dart';

import 'equipment_controller.dart';

class EquipmentPage extends GetView<EquipmentController> {
  const EquipmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Obx(() => EquipmentSlotsSection(controller: controller)),
          const Divider(thickness: 2, height: 24),
          Obx(() => BackpackFiltersSection(controller: controller)),
          const SizedBox(height: 16),
          Obx(() => BackpackInventoryGrid(controller: controller)),
        ],
      ),
    );
  }
}
