import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/models/item_model.dart';
import 'package:gotd/app/features/missions/presentation/mission_details/mission_details_controller.dart';

class MissionRequirementsRewardsSection extends StatelessWidget {
  const MissionRequirementsRewardsSection({
    super.key,
    required this.controller,
    required this.itemRequisito,
    required this.previousMissionId,
    required this.atributos,
    required this.itemRecompensa,
    required this.xp,
  });

  final MissionDetailsController controller;
  final String? itemRequisito;
  final String? previousMissionId;
  final Map<String, int> atributos;
  final ItemModel? itemRecompensa;
  final int xp;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if ((itemRequisito ?? '').isNotEmpty || (previousMissionId ?? '').isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'REQUISITOS:',
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: Colors.orange.shade300),
              ),
              const SizedBox(height: 8),
              if ((itemRequisito ?? '').isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Obx(
                    () => ListTile(
                      leading: Icon(Icons.inventory, color: Colors.orange.shade300),
                      title: Text(
                        'Item requerido: $itemRequisito',
                        style: TextStyle(
                          color: controller.hasRequiredItem.value
                              ? null
                              : Colors.red.shade400,
                          decoration: controller.hasRequiredItem.value
                              ? null
                              : TextDecoration.lineThrough,
                          fontStyle: controller.hasRequiredItem.value
                              ? null
                              : FontStyle.italic,
                        ),
                      ),
                      subtitle: controller.hasRequiredItem.value
                          ? null
                          : Text(
                              'Você não possui este item.',
                              style: TextStyle(color: Colors.red.shade400),
                            ),
                      dense: true,
                    ),
                  ),
                ),
              if ((previousMissionId ?? '').isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Obx(
                    () => ListTile(
                      leading: Icon(
                        Icons.history_toggle_off,
                        color: Colors.orange.shade300,
                      ),
                      title: Text(
                        'Missão anterior: $previousMissionId',
                        style: TextStyle(
                          color: controller.isPreviousMissionCompleted.value
                              ? null
                              : Colors.red.shade400,
                          decoration: controller.isPreviousMissionCompleted.value
                              ? null
                              : TextDecoration.lineThrough,
                          fontStyle: controller.isPreviousMissionCompleted.value
                              ? null
                              : FontStyle.italic,
                        ),
                      ),
                      subtitle: controller.isPreviousMissionCompleted.value
                          ? null
                          : Text(
                              'Esta missão ainda não foi concluída.',
                              style: TextStyle(color: Colors.red.shade400),
                            ),
                      dense: true,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
            ],
          ),
        Text(
          'RECOMPENSAS:',
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: Colors.green.shade300),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            children: [
              Icon(Icons.star_outline, size: 18, color: Colors.amber.shade300),
              const SizedBox(width: 8),
              Text('$xp XP', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
        ...atributos.entries.map(
          (entry) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                Icon(
                  Icons.add_circle_outline,
                  size: 18,
                  color: Colors.green.shade300,
                ),
                const SizedBox(width: 8),
                Text(
                  '${entry.key.capitalizeFirst!}: +${entry.value}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        if (itemRecompensa != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              children: [
                const Icon(Icons.card_giftcard, size: 18),
                const SizedBox(width: 8),
                Text(
                  'Item: ${itemRecompensa!.nome}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
