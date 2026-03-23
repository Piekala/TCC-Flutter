import 'package:flutter/material.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/npc_model.dart';
import 'package:gotd/app/features/missions/presentation/mission_details/mission_details_controller.dart';

class MissionDialoguePanel extends StatelessWidget {
  const MissionDialoguePanel({
    super.key,
    required this.controller,
    required this.mission,
    required this.npc,
  });

  final MissionDetailsController controller;
  final MissionModel mission;
  final NpcModel npc;

  @override
  Widget build(BuildContext context) {
    final isLastDialogue =
        controller.currentDialogueIndex.value == mission.dialogos.length - 1;

    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(20),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.35,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            npc.name,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: SingleChildScrollView(
              child: Text(
                mission.dialogos[controller.currentDialogueIndex.value],
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: controller.nextDialogue,
              child: Text(isLastDialogue ? 'Entendido' : 'Próximo'),
            ),
          ),
        ],
      ),
    );
  }
}
