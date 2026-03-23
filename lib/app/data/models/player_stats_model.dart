import 'package:cloud_firestore/cloud_firestore.dart';

class PlayerStatsModel {
  const PlayerStatsModel({
    required this.userId,
    required this.displayName,
    required this.level,
    required this.currentXp,
    required this.xpToNextLevel,
    required this.totalXp,
    required this.lastUpdated,
    required this.atributos,
    this.equippedItems = const {},
    this.dailyLastReset,
  });

  final String userId;
  final String displayName;
  final int level;
  final int currentXp;
  final int xpToNextLevel;
  final int totalXp;
  final Timestamp lastUpdated;
  final Map<String, int> atributos;

  /// Chave: slot do equipamento. Valor: id do item equipado.
  final Map<String, String> equippedItems;

  /// Marca o ultimo reset de diarias aplicado ao jogador.
  final Timestamp? dailyLastReset;

  factory PlayerStatsModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final atributosMap = Map<String, int>.from(data['atributos'] ?? {});
    final equipped = Map<String, String>.from(data['equippedItems'] ?? {});

    return PlayerStatsModel(
      userId: doc.id,
      displayName: data['displayName'] ?? 'Aventureiro Anonimo',
      level: data['level'] ?? 1,
      currentXp: data['currentXp'] ?? 0,
      xpToNextLevel: data['xpToNextLevel'] ?? 100,
      totalXp: data['totalXp'] ?? 0,
      lastUpdated: data['lastUpdated'] ?? Timestamp.now(),
      atributos: atributosMap,
      equippedItems: equipped,
      dailyLastReset: data['dailyLastReset'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'displayName': displayName,
      'level': level,
      'currentXp': currentXp,
      'xpToNextLevel': xpToNextLevel,
      'totalXp': totalXp,
      'lastUpdated': FieldValue.serverTimestamp(),
      'atributos': atributos,
      'equippedItems': equippedItems,
      'dailyLastReset': dailyLastReset,
    };
  }
}
