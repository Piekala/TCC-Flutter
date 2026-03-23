import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'ranking_controller.dart';

class RankingPage extends GetView<RankingController> {
  const RankingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.topPlayers.isEmpty) {
          return const Center(child: Text('Nenhum jogador no ranking ainda.'));
        }

        return ListView.builder(
          itemCount: controller.topPlayers.length,
          itemBuilder: (context, index) {
            final player = controller.topPlayers[index];
            final rank = index + 1;

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                  child: Text(
                    '$rank',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                title: Text(player.displayName),
                subtitle: Text(
                  'Nível ${player.level} - XP total: ${player.totalXp}',
                ),
                trailing: const Icon(Icons.leaderboard),
              ),
            );
          },
        );
      }),
    );
  }
}
