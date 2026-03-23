import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gotd/app/features/shared/application/normalize_dnd_attribute_map.dart';

class ItemModel {
  const ItemModel({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.tipo,
    required this.efeitos,
    this.imageUrl = 'https://via.placeholder.com/100',
    this.slot,
  });

  final String id;
  final String nome;
  final String descricao;
  final String tipo;
  final Map<String, dynamic> efeitos;
  final String imageUrl;
  final String? slot;

  factory ItemModel.fromMap(Map<String, dynamic> data) {
    final legacyBonus = Map<String, int>.from(data['bonusAtributos'] ?? {});
    final rawEffects = data['efeitos'] is Map<String, dynamic>
        ? normalizeItemEffects(Map<String, dynamic>.from(data['efeitos']))
        : normalizeItemEffects(<String, dynamic>{...legacyBonus});

    return ItemModel(
      id: data['id'] ?? '',
      nome: data['nome'] ?? 'Item Desconhecido',
      descricao: data['descricao'] ?? 'Sem descrição',
      tipo: data['tipo'] ?? _inferType(rawEffects, data['slot']),
      efeitos: rawEffects,
      imageUrl: data['imageUrl'] ?? 'https://via.placeholder.com/100',
      slot: data['slot'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'tipo': tipo,
      'efeitos': efeitos,
      'imageUrl': imageUrl,
      'slot': slot,
    };
  }

  factory ItemModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ItemModel.fromMap({
      'id': doc.id,
      ...data,
    });
  }

  static String _inferType(Map<String, dynamic> effects, String? slot) {
    if (effects.containsKey('cura')) {
      return 'consumivel';
    }
    if (slot != null && slot.isNotEmpty) {
      return 'equipamento';
    }
    return 'chave';
  }
}
