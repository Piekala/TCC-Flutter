import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'roadmap_details_controller.dart';

class RoadmapDetailsPage extends GetView<RoadmapDetailsController> {
  const RoadmapDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(controller.roadmap.value?.tema ?? 'Detalhes da jornada'),
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 1,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final roadmap = controller.roadmap.value;
        if (roadmap?.generationStatus == 'generating') {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Esta jornada ainda está sendo gerada. Tente novamente em instantes.',
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        if (roadmap?.generationStatus == 'failed') {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                roadmap?.generationError ??
                    'Não foi possível concluir a geração desta jornada.',
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        if (controller.roadmapDetails.value == null || controller.missions.isEmpty) {
          return const Center(
            child: Text('Nenhum detalhe ou missão encontrada para esta jornada.'),
          );
        }

        final subthemesWithMissions = controller.getSubthemesWithMissions();

        return ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.roadmap.value?.descricao ?? '',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Progresso geral:',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  LinearProgressIndicator(
                    value: controller.progress.value,
                    backgroundColor: Colors.grey.shade300,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${(controller.progress.value * 100).toStringAsFixed(0)}%',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            ...subthemesWithMissions.entries.map((entry) {
              final subtheme = entry.key;
              final missionsForSubtheme = entry.value;

              return ExpansionTile(
                title: Text(
                  subtheme.nome,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                leading: const Icon(Icons.folder_open),
                children: missionsForSubtheme.map((mission) {
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    elevation: 2,
                    child: ListTile(
                      leading: Icon(
                        mission.concluida
                            ? Icons.check_circle
                            : Icons.circle_outlined,
                        color: mission.concluida ? Colors.green : Colors.grey,
                      ),
                      title: Text(mission.titulo),
                      subtitle: Text(mission.descricaoReal),
                      onTap: () => controller.onMissionTapped(mission.id),
                      trailing: const Icon(Icons.arrow_forward_ios),
                    ),
                  );
                }).toList(),
              );
            }),
          ],
        );
      }),
    );
  }
}
