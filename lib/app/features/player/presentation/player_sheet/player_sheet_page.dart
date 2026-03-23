import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/models/player_stats_model.dart';
import 'package:gotd/app/routes/app_routes.dart';

import 'player_sheet_controller.dart';

class PlayerSheetPage extends GetView<PlayerSheetController> {
  const PlayerSheetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Get.toNamed(AppRoutes.SETTINGS),
            tooltip: 'Configurações',
          ),
        ],
      ),
      body: StreamBuilder<PlayerStatsModel?>(
        stream: controller.streamPlayerStats(controller.userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Ficha não encontrada.'));
          }

          final stats = snapshot.data!;
          final progress = stats.xpToNextLevel > 0
              ? (stats.currentXp / stats.xpToNextLevel)
              : 0.0;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(context, stats),
                const SizedBox(height: 24),
                _buildStatCard(context, 'Nível', stats.level.toString()),
                const SizedBox(height: 10),
                _buildXpCard(context, stats, progress),
                const SizedBox(height: 10),
                _buildStatCard(context, 'Total de XP', stats.totalXp.toString()),
                const SizedBox(height: 24),
                Text('Atributos', style: Theme.of(context).textTheme.titleLarge),
                const Divider(),
                const SizedBox(height: 10),
                _buildAttributeGrid(context, stats.atributos),
                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, PlayerStatsModel stats) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: Icon(
            Icons.person,
            size: 40,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          stats.displayName,
          style: Theme.of(context).textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value) {
    return Card(
      elevation: 2,
      child: ListTile(
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: Text(value, style: Theme.of(context).textTheme.titleMedium),
      ),
    );
  }

  Widget _buildXpCard(BuildContext context, PlayerStatsModel stats, double progress) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Experiência atual',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Text('${stats.currentXp} / ${stats.xpToNextLevel}'),
              ],
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress.clamp(0, 1),
              minHeight: 12,
              borderRadius: BorderRadius.circular(10),
              backgroundColor: Colors.grey.shade300,
              color: Colors.blueAccent,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttributeGrid(BuildContext context, Map<String, int> atributos) {
    const attributeOrder = [
      'Força',
      'Destreza',
      'Constituição',
      'Inteligência',
      'Sabedoria',
      'Carisma',
    ];

    final orderedAttributes =
        attributeOrder.where((key) => atributos.containsKey(key)).toList();

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1,
      ),
      itemCount: orderedAttributes.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final key = orderedAttributes[index];
        final value = atributos[key] ?? 0;
        final modifier = _calculateModifier(value);
        final modifierLabel = modifier >= 0 ? '+$modifier' : '$modifier';

        return Card(
          elevation: 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                key,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                value.toString(),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Mod: $modifierLabel',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        );
      },
    );
  }

  int _calculateModifier(int score) {
    return ((score - 10) / 2).floor();
  }
}
