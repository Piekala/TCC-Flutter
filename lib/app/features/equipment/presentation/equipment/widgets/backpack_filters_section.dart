import 'package:flutter/material.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_controller.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_slot_metadata.dart';

class BackpackFiltersSection extends StatelessWidget {
  const BackpackFiltersSection({
    super.key,
    required this.controller,
  });

  final EquipmentController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Mochila', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          TextField(
            controller: controller.searchController,
            onChanged: controller.updateSearchQuery,
            decoration: InputDecoration(
              hintText: 'Buscar item...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Theme.of(context).colorScheme.surface.withValues(alpha: 0.5),
              contentPadding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 35,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: EquipmentSlotMetadata.labels.entries.map((entry) {
                final isSelected = controller.selectedSlotFilter.value == entry.key;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(entry.value),
                    avatar: Icon(EquipmentSlotMetadata.icons[entry.key], size: 18),
                    selected: isSelected,
                    onSelected: (_) => controller.updateSlotFilter(entry.key),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
