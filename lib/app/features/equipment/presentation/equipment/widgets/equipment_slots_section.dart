import 'package:flutter/material.dart';
import 'package:gotd/app/data/models/item_model.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_controller.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_slot_metadata.dart';

class EquipmentSlotsSection extends StatelessWidget {
  const EquipmentSlotsSection({
    super.key,
    required this.controller,
  });

  final EquipmentController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _EquipmentSlotTile(
                controller: controller,
                slotKey: 'head',
                item: controller.equippedItemsMap['head'],
              ),
              _EquipmentSlotTile(
                controller: controller,
                slotKey: 'chest',
                item: controller.equippedItemsMap['chest'],
              ),
              _EquipmentSlotTile(
                controller: controller,
                slotKey: 'legs',
                item: controller.equippedItemsMap['legs'],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _EquipmentSlotTile(
                controller: controller,
                slotKey: 'mainHand',
                item: controller.equippedItemsMap['mainHand'],
              ),
              _EquipmentSlotTile(
                controller: controller,
                slotKey: 'offHand',
                item: controller.equippedItemsMap['offHand'],
              ),
              _EquipmentSlotTile(
                controller: controller,
                slotKey: 'accessory',
                item: controller.equippedItemsMap['accessory'],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EquipmentSlotTile extends StatelessWidget {
  const _EquipmentSlotTile({
    required this.controller,
    required this.slotKey,
    required this.item,
  });

  final EquipmentController controller;
  final String slotKey;
  final ItemModel? item;

  @override
  Widget build(BuildContext context) {
    final label = EquipmentSlotMetadata.labels[slotKey] ?? 'Slot';

    return GestureDetector(
      onTap: item == null ? null : () => controller.showItemDetails(item!, isEquipped: true),
      onLongPress: item == null ? null : () => controller.unequipItem(slotKey),
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.5),
          ),
        ),
        child: item == null
            ? Center(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              )
            : Tooltip(
                message: '${item!.nome}\n(Segure para desequipar)',
                child: Icon(
                  EquipmentSlotMetadata.icons[item!.slot!] ?? Icons.inventory_2_outlined,
                  size: 40,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
      ),
    );
  }
}
