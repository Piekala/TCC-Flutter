import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/models/item_model.dart';

class ItemDetailsPopup extends StatelessWidget {
  final ItemModel item;
  final VoidCallback? onEquip;
  final VoidCallback? onUnequip;
  final bool isEquipped;

  const ItemDetailsPopup({
    super.key,
    required this.item,
    this.onEquip,
    this.onUnequip,
    this.isEquipped = false,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(item.nome),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Descrição: ${item.descricao}'),
            const SizedBox(height: 8),
            Text('Tipo: ${item.tipo.capitalizeFirst ?? item.tipo}'),
            if (item.slot != null) ...[
              const SizedBox(height: 8),
              Text('Slot: ${item.slot!.capitalizeFirst!}'),
            ],
            if (item.efeitos.isNotEmpty) ...[
              const SizedBox(height: 8),
              const Text('Efeitos:'),
              ...item.efeitos.entries.map(
                (entry) => Text(
                  '  - ${entry.key.capitalizeFirst!}: ${entry.value}',
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Fechar'),
        ),
        if (isEquipped)
          ElevatedButton(
            onPressed: onUnequip,
            child: const Text('Desequipar'),
          )
        else if (item.slot != null)
          ElevatedButton(
            onPressed: onEquip,
            child: const Text('Equipar'),
          ),
      ],
    );
  }
}
