import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gotd/app/data/models/item_model.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/player_stats_model.dart';
import 'package:gotd/app/features/player/application/build_attribute_increment_updates.dart';
import 'package:gotd/app/features/player/application/calculate_player_progression.dart';
import 'package:gotd/app/features/player/application/filter_attribute_effects.dart';

class PlayerService {
  PlayerService({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  DocumentReference<Map<String, dynamic>> _statsRef(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('playerData')
        .doc('stats');
  }

  CollectionReference<Map<String, dynamic>> _inventoryItemsRef(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('playerData')
        .doc('inventory')
        .collection('items');
  }

  DocumentReference<Map<String, dynamic>> _rankingRef(String userId) {
    return _db.collection('ranking').doc(userId);
  }

  Future<bool> doesPlayerSheetExist(String userId) async {
    if (userId.isEmpty) {
      return false;
    }

    try {
      final doc = await _statsRef(userId).get();
      return doc.exists;
    } catch (_) {
      return false;
    }
  }

  Future<void> createPlayerSheet(String userId, PlayerStatsModel newSheet) async {
    if (userId.isEmpty) {
      return;
    }

    await _statsRef(userId).set(newSheet.toFirestore());
  }

  Future<void> applyMissionRewards(String userId, MissionModel mission) async {
    if (userId.isEmpty) {
      return;
    }

    await _updatePlayerAttributes(userId, mission.atributosDND);

    if (mission.itemRecompensa != null) {
      await addPlayerItem(userId, mission.itemRecompensa!);
    }

    await _addXpAndSyncRanking(userId, mission.xp);
  }

  Future<void> _updatePlayerAttributes(
    String userId,
    Map<String, int> attributesToAdd,
  ) async {
    final updates = buildAttributeIncrementUpdates(attributesToAdd);
    if (updates.isNotEmpty) {
      await _statsRef(userId).update(updates);
    }
  }

  Future<String> addPlayerItem(String userId, ItemModel item) async {
    final docRef = await _inventoryItemsRef(userId).add(item.toMap());
    await docRef.update({'id': docRef.id});
    return docRef.id;
  }

  Future<bool> hasItem(String userId, String itemId) async {
    if (userId.isEmpty || itemId.isEmpty) {
      return false;
    }

    try {
      final querySnapshot = await _inventoryItemsRef(
        userId,
      ).where('id', isEqualTo: itemId).limit(1).get();
      return querySnapshot.docs.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<PlayerStatsModel?> loadPlayerStats(String userId) async {
    final doc = await _statsRef(userId).get();
    if (!doc.exists) {
      return null;
    }

    return PlayerStatsModel.fromFirestore(doc);
  }

  Stream<PlayerStatsModel?> streamPlayerStats(String userId) {
    return _statsRef(userId).snapshots().map(
          (snapshot) =>
              snapshot.exists ? PlayerStatsModel.fromFirestore(snapshot) : null,
        );
  }

  Future<void> removeItem(String userId, String itemId) async {
    if (userId.isEmpty || itemId.isEmpty) {
      return;
    }

    try {
      final querySnapshot = await _inventoryItemsRef(
        userId,
      ).where('id', isEqualTo: itemId).limit(1).get();
      if (querySnapshot.docs.isNotEmpty) {
        await querySnapshot.docs.first.reference.delete();
      }
    } catch (_) {}
  }

  Future<void> _addXpAndSyncRanking(String userId, int xpGained) async {
    final statsDocRef = _statsRef(userId);
    final doc = await statsDocRef.get();
    if (!doc.exists) {
      return;
    }

    final progression = calculatePlayerProgression(
      statsData: doc.data(),
      xpGained: xpGained,
      pickAttributeIndex: (max) => Random().nextInt(max),
    );

    final updates = <String, dynamic>{
      ...buildAttributeIncrementUpdates(progression.bonusAttributes),
      'level': progression.level,
      'currentXp': progression.currentXp,
      'xpToNextLevel': progression.xpToNextLevel,
      'totalXp': progression.totalXp,
      'lastUpdated': FieldValue.serverTimestamp(),
    };

    await statsDocRef.update(updates);

    if (xpGained > 0 || progression.didLevelUp) {
      await _updateRankingEntry(userId, progression.level, progression.totalXp);
    }
  }

  Future<List<ItemModel>> getPlayerItems(String userId) async {
    if (userId.isEmpty) {
      return [];
    }

    try {
      final snapshot = await _inventoryItemsRef(userId).get();
      return snapshot.docs.map((doc) => ItemModel.fromMap(doc.data())).toList();
    } catch (_) {
      return [];
    }
  }

  Future<ItemModel?> getItemById(String userId, String itemId) async {
    if (userId.isEmpty || itemId.isEmpty) {
      return null;
    }

    try {
      final doc = await _inventoryItemsRef(userId).doc(itemId).get();
      return doc.exists ? ItemModel.fromMap(doc.data()!) : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> equipItem(
    String userId,
    ItemModel newItem,
    PlayerStatsModel? currentStats,
  ) async {
    if (userId.isEmpty || currentStats == null || newItem.slot == null) {
      return;
    }

    final slot = newItem.slot!;
    final updates = <String, dynamic>{};
    final newEquippedItems = Map<String, String>.from(currentStats.equippedItems);

    final oldItemId = currentStats.equippedItems[slot];
    if (oldItemId != null) {
      final oldItem = await getItemById(userId, oldItemId);
      if (oldItem != null) {
        updates.addAll(
          buildAttributeIncrementUpdates(
            _scaledAttributeEffects(oldItem.efeitos, multiplier: -1),
          ),
        );
      }
    }

    updates.addAll(buildAttributeIncrementUpdates(_scaledAttributeEffects(newItem.efeitos)));
    newEquippedItems[slot] = newItem.id;
    updates['equippedItems'] = newEquippedItems;

    await _statsRef(userId).update(updates);
  }

  Future<void> unequipItem(
    String userId,
    String slot,
    PlayerStatsModel? currentStats,
  ) async {
    if (userId.isEmpty || currentStats == null || !currentStats.equippedItems.containsKey(slot)) {
      return;
    }

    final oldItemId = currentStats.equippedItems[slot];
    if (oldItemId == null) {
      return;
    }

    final newEquippedItems = Map<String, String>.from(currentStats.equippedItems);
    final oldItem = await getItemById(userId, oldItemId);

    if (oldItem == null) {
      newEquippedItems.remove(slot);
      await _statsRef(userId).update({'equippedItems': newEquippedItems});
      return;
    }

    final updates = <String, dynamic>{
      ...buildAttributeIncrementUpdates(
        _scaledAttributeEffects(oldItem.efeitos, multiplier: -1),
      ),
    };
    newEquippedItems.remove(slot);
    updates['equippedItems'] = newEquippedItems;

    await _statsRef(userId).update(updates);
  }

  Map<String, int> _scaledAttributeEffects(
    Map<String, dynamic> effects, {
    int multiplier = 1,
  }) {
    final filteredEffects = filterAttributeEffects(effects);
    return filteredEffects.map((key, value) => MapEntry(key, value * multiplier));
  }

  Future<void> _updateRankingEntry(String userId, int level, int totalXp) async {
    final statsDoc = await _statsRef(userId).get();
    final displayName = statsDoc.data()?['displayName'] ?? 'Aventureiro Anônimo';

    await _rankingRef(userId).set({
      'displayName': displayName,
      'level': level,
      'totalXp': totalXp,
      'lastUpdated': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
