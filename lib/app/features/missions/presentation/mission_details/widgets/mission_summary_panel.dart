import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/features/missions/presentation/mission_details/mission_details_controller.dart';
import 'package:gotd/app/features/missions/presentation/mission_details/widgets/mission_requirements_rewards_section.dart';

class MissionSummaryPanel extends StatelessWidget {
  const MissionSummaryPanel({
    super.key,
    required this.controller,
    required this.mission,
  });

  final MissionDetailsController controller;
  final MissionModel mission;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.6,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              mission.descricaoFantasia,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const Divider(height: 30, thickness: 1),
            Text(
              'OBJETIVO:',
              style: Theme.of(context).textTheme.labelSmall,
            ),
            const SizedBox(height: 4),
            Text(
              mission.descricaoReal,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            MissionRequirementsRewardsSection(
              controller: controller,
              itemRequisito: mission.itemRequisito,
              previousMissionId: mission.previousMissionId,
              atributos: mission.atributosDND,
              itemRecompensa: mission.itemRecompensa,
              xp: mission.xp,
            ),
            const SizedBox(height: 20),
            Obx(() {
              final isDisabled = controller.isCompletingMission.value ||
                  mission.concluida ||
                  !controller.hasRequiredItem.value ||
                  !controller.isPreviousMissionCompleted.value;

              late final String buttonText;
              if (mission.concluida) {
                buttonText = 'Missão concluída';
              } else if (!controller.hasRequiredItem.value) {
                buttonText = 'Item necessário ausente';
              } else if (!controller.isPreviousMissionCompleted.value) {
                buttonText = 'Missão anterior pendente';
              } else {
                buttonText = 'Concluir missão';
              }

              return ElevatedButton(
                onPressed: isDisabled ? null : controller.completeMission,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: controller.isCompletingMission.value
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(buttonText),
              );
            }),
          ],
        ),
      ),
    );
  }
}
