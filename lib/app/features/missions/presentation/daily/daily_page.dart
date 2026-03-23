import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/global/widgets/popups/add_daily_popup.dart';
import 'daily_controller.dart';

class DailyPage extends GetView<DailyController> {
  const DailyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.dailyMissionsList.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Nenhuma missão diária criada.\nClique no '+' para gerar uma com IA!",
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 80),
          itemCount: controller.dailyMissionsList.length,
          itemBuilder: (context, index) {
            final mission = controller.dailyMissionsList[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: ListTile(
                title: Text(mission.titulo),
                subtitle: Text(
                  mission.descricaoReal,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                leading: Icon(
                  mission.concluida ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: mission.concluida ? Colors.green : colorScheme.secondary,
                ),
                onTap: () => controller.onDiariaTapped(mission),
              ),
            );
          },
        );
      }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 80.0),
        child: FloatingActionButton.extended(
          heroTag: 'fabDaily',
          onPressed: () => _openAddDailyPopup(context),
          backgroundColor: colorScheme.secondary,
          foregroundColor: colorScheme.onSecondary,
          icon: const Icon(Icons.add),
          label: const Text('Nova Diária'),
        ),
      ),
    );
  }

  void _openAddDailyPopup(BuildContext context) {
    Get.dialog(
      AddDailyPopup(
        onSaveRecurrent: (name) async {
          await controller.submitNewRecurrent(name);
        },
      ),
      barrierDismissible: true,
    );
  }
}
