import 'package:flutter/material.dart';
import 'package:gotd/app/data/models/item_model.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_controller.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_slot_metadata.dart';

class BackpackInventoryGrid extends StatelessWidget {
  const BackpackInventoryGrid({
    super.key,
    required this.controller,
  });

  final EquipmentController controller;

  @override
  Widget build(BuildContext context) {
    if (controller.isLoading.value) {
      return const Expanded(child: Center(child: CircularProgressIndicator()));
    }
    if (controller.filteredBackpackItems.isEmpty) {
      return const Expanded(child: Center(child: Text('Nenhum item encontrado.')));
    }

    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.8,
        ),
        itemCount: controller.filteredBackpackItems.length,
        itemBuilder: (context, index) {
          final item = controller.filteredBackpackItems[index];
          return GestureDetector(
            onTap: () => controller.showItemDetails(item),
            child: Card(
              elevation: 1,
              child: Tooltip(
                message: item.nome,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _getIconForItem(item),
                      size: 30,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.nome,
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getIconForItem(ItemModel? item) {
    if (item == null || item.slot == null) {
      return Icons.inventory_2_outlined;
    }
    return EquipmentSlotMetadata.icons[item.slot!] ?? Icons.inventory_2_outlined;
  }
}
