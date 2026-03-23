import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/features/missions/presentation/mission_details/widgets/mission_dialogue_panel.dart';
import 'package:gotd/app/features/missions/presentation/mission_details/widgets/mission_summary_panel.dart';

import 'mission_details_controller.dart';

class MissionDetailsPage extends GetView<MissionDetailsController> {
  const MissionDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(controller.mission.value?.titulo ?? 'Carregando missão...'),
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 1,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.mission.value == null || controller.currentNpc.value == null) {
          return const Center(child: Text('Erro ao carregar missão ou NPC.'));
        }

        final mission = controller.mission.value!;
        final npc = controller.currentNpc.value!;

        return Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.surface,
                    Theme.of(context).colorScheme.surface,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(top: AppBar().preferredSize.height + 20),
                child: Image.asset(
                  npc.imagePath,
                  height: MediaQuery.of(context).size.height * 0.4,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Obx(
                () => controller.dialogueFinished.value
                    ? MissionSummaryPanel(
                        controller: controller,
                        mission: mission,
                      )
                    : MissionDialoguePanel(
                        controller: controller,
                        mission: mission,
                        npc: npc,
                      ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
