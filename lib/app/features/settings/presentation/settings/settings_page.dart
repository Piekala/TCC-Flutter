import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/services/firestore_service.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';
import 'settings_controller.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          _buildSectionHeader(context, 'Geral'),
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: const Text('Modo escuro'),
            trailing: Obx(
              () => Switch(
                value: controller.isDarkMode.value,
                onChanged: controller.toggleDarkMode,
                activeColor: theme.colorScheme.primary,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.notifications_outlined),
            title: const Text('Notificações de missão'),
            subtitle: const Text('Lembrar-me das diárias'),
            trailing: Switch(
              value: false,
              onChanged: (_) {
                UiFeedback.warning(
                  'Aviso',
                  'A configuração de notificações ainda não foi implementada.',
                );
              },
            ),
          ),
          const Divider(),
          _buildSectionHeader(context, 'Conta'),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text('Sair da conta'),
            onTap: controller.logout,
          ),
          const Divider(),
          _buildSectionHeader(context, 'Dados'),
          ListTile(
            leading: const Icon(Icons.cleaning_services_outlined),
            title: const Text('Limpar cache de imagens'),
            onTap: () {
              UiFeedback.success('Sucesso', 'Cache de imagens limpo (simulado).');
            },
          ),
          ListTile(
            leading: const Icon(Icons.refresh),
            title: const Text('Forçar reinício das diárias'),
            subtitle: const Text('Use se suas missões não resetaram hoje.'),
            onTap: () async {
              Get.dialog(
                AlertDialog(
                  title: const Text('Forçar reset?'),
                  content: const Text(
                    'Isso marcará todas as suas missões diárias como não concluídas.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text('Cancelar'),
                    ),
                    TextButton(
                      onPressed: () async {
                        Get.back();
                        final userId =
                            Get.find<AuthController>().currentUser.value?.uid ?? '';
                        if (userId.isNotEmpty) {
                          await Get.find<FirestoreService>()
                              .forceResetDailyMissions(userId);
                          UiFeedback.success(
                            'Sucesso',
                            'Missões diárias resetadas com sucesso.',
                          );
                        }
                      },
                      child: const Text(
                        'Resetar',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const Divider(),
          _buildSectionHeader(context, 'Sobre'),
          ListTile(
            title: const Text('Versão do aplicativo'),
            trailing: Text('1.0.0 (Beta)', style: theme.textTheme.bodyMedium),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Créditos'),
            onTap: () {
              Get.defaultDialog(
                title: 'Créditos',
                content: const Text(
                  'Desenvolvido por: Leonardo Piekala Severo\nOrientadora: Prof. Dr. Roseclea Duarte Medina',
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8, left: 16),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}
