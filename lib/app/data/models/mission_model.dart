import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gotd/app/data/models/item_model.dart';
import 'package:gotd/app/features/shared/application/normalize_dnd_attribute_map.dart';

class MissionModel {
  MissionModel({
    required this.id,
    required this.titulo,
    required this.descricaoReal,
    required this.descricaoFantasia,
    required this.dialogos,
    required this.atributosDND,
    this.itemRecompensa,
    this.xp = 50,
    this.itemRequisito,
    this.previousMissionId,
    this.dificuldade = 'Médio',
    this.status = 'Disponível',
    this.narrativa = const <String, dynamic>{},
    this.concluida = false,
  });

  final String id;
  final String titulo;
  final String descricaoReal;
  final String descricaoFantasia;
  final List<String> dialogos;
  final Map<String, int> atributosDND;
  final ItemModel? itemRecompensa;
  final int xp;
  final String? itemRequisito;
  final String? previousMissionId;
  final String dificuldade;
  final String status;
  final Map<String, dynamic> narrativa;
  bool concluida;

  factory MissionModel.fromJson(Map<String, dynamic> json) {
    return MissionModel(
      id: json['id'] ?? '',
      titulo: json['titulo'] ?? json['nomeFantasia'] ?? 'Missão Desconhecida',
      descricaoReal: json['descricaoReal'] ?? json['descricao'] ?? 'Sem descrição',
      descricaoFantasia:
          json['descricaoFantasia'] ?? 'Sem descrição fantasiosa',
      dialogos: List<String>.from(
        (json['narrativa']?['dialogos']) ?? json['dialogos'] ?? <String>[],
      ),
      atributosDND: normalizeDndAttributeMap(
        Map<dynamic, dynamic>.from(json['atributosDND'] ?? <String, int>{}),
      ),
      itemRecompensa: json['itemRecompensa'] != null
          ? ItemModel.fromMap(json['itemRecompensa'] as Map<String, dynamic>)
          : (json['recompensaItem'] != null
              ? ItemModel.fromMap(json['recompensaItem'] as Map<String, dynamic>)
              : null),
      xp: json['xp'] ?? json['recompensaXp'] ?? 50,
      itemRequisito: json['itemRequisito'] ??
          json['itemRequeridoId'] ??
          (json['requerEquipamento'] == true && json['recompensaItem'] != null
              ? (json['recompensaItem'] as Map<String, dynamic>)['id']
              : null),
      previousMissionId: json['previousMissionId'],
      dificuldade: json['dificuldade'] ?? 'Médio',
      status: json['status'] ?? 'Disponível',
      narrativa: Map<String, dynamic>.from(
        json['narrativa'] ??
            {
              'titulo': json['titulo'] ?? json['nomeFantasia'] ?? 'Narrativa',
              'descricao': json['descricaoFantasia'] ?? '',
              'dialogos': json['dialogos'] ?? <String>[],
            },
      ),
      concluida: json['concluida'] ?? false,
    );
  }

  factory MissionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MissionModel.fromJson({
      'id': doc.id,
      ...data,
    });
  }

  Map<String, dynamic> toFirestore() {
    return {
      'titulo': titulo,
      'descricaoReal': descricaoReal,
      'descricaoFantasia': descricaoFantasia,
      'dialogos': dialogos,
      'atributosDND': atributosDND,
      'itemRecompensa': itemRecompensa?.toMap(),
      'xp': xp,
      'itemRequisito': itemRequisito,
      'previousMissionId': previousMissionId,
      'dificuldade': dificuldade,
      'status': status,
      'narrativa': {
        'titulo': narrativa['titulo'] ?? titulo,
        'descricao': narrativa['descricao'] ?? descricaoFantasia,
        'dialogos': narrativa['dialogos'] ?? dialogos,
      },
      'concluida': concluida,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
