import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/models/roadmap_model.dart';
import 'package:gotd/app/global/widgets/popups/add_journey_popup.dart';

import 'journeys_controller.dart';

class JourneysPage extends GetView<JourneysController> {
  const JourneysPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      extendBody: true,
      body: Obx(() {
        if (controller.isLoadingJornadas.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.jornadasList.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "Nenhuma jornada encontrada.\nClique no '+' para criar uma nova.",
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          itemCount: controller.jornadasList.length,
          itemBuilder: (context, index) {
            final jornada = controller.jornadasList[index];
            return _buildJourneyCard(context, jornada);
          },
        );
      }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 80),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: 0.5),
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: FloatingActionButton.extended(
                heroTag: 'fabJourney',
                onPressed: () => _openAddJourneyPopup(context),
                elevation: 6,
                backgroundColor: colorScheme.primary.withValues(alpha: 0.8),
                foregroundColor: colorScheme.onPrimary,
                icon: const Icon(Icons.map_outlined),
                label: const Text('Nova Jornada'),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildJourneyCard(BuildContext context, RoadmapModel roadmap) {
    final total = roadmap.totalMissionsCount;
    final completed = roadmap.completedMissionsCount;
    final progress = total > 0 ? completed / total : 0.0;
    final status = roadmap.generationStatus;

    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        leading: Icon(
          Icons.map_outlined,
          color: Theme.of(context).colorScheme.primary,
          size: 30,
        ),
        title: Text(
          roadmap.tema,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(roadmap.descricao),
            const SizedBox(height: 8),
            _buildStatusChip(context, roadmap),
            const SizedBox(height: 8),
            if (status == 'ready' && total > 0) ...[
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey[300],
                color: Theme.of(context).colorScheme.secondary,
                minHeight: 6,
                borderRadius: BorderRadius.circular(5),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '$completed de $total missões (${(progress * 100).toStringAsFixed(0)}%)',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ] else if (status == 'generating') ...[
              Text(
                'A estrutura ainda está sendo montada.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ] else if (status == 'failed') ...[
              Text(
                roadmap.generationError ?? 'Falha ao gerar esta jornada.',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.redAccent),
              ),
            ] else ...[
              Text(
                'Nenhuma missão criada para esta jornada.',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
              ),
            ],
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => controller.onJornadaTapped(roadmap),
      ),
    );
  }

  Widget _buildStatusChip(BuildContext context, RoadmapModel roadmap) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (roadmap.generationStatus) {
      case 'generating':
        return Chip(
          label: const Text('Gerando'),
          avatar: const SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          visualDensity: VisualDensity.compact,
        );
      case 'failed':
        return Chip(
          label: const Text('Falhou'),
          avatar: const Icon(Icons.error_outline, size: 16),
          backgroundColor: Colors.red.withValues(alpha: 0.12),
          visualDensity: VisualDensity.compact,
        );
      default:
        return Chip(
          label: const Text('Pronta'),
          avatar: Icon(
            Icons.check_circle_outline,
            size: 16,
            color: colorScheme.primary,
          ),
          backgroundColor: colorScheme.primary.withValues(alpha: 0.12),
          visualDensity: VisualDensity.compact,
        );
    }
  }

  void _openAddJourneyPopup(BuildContext context) {
    Get.dialog(
      AddJourneyPopup(
        onSaveEvolutionary: (title, category) async {
          await controller.submitNewEvolutionary(title, category);
        },
      ),
      barrierDismissible: true,
    );
  }
}
