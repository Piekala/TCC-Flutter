import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gotd/app/data/models/mission_model.dart';
import 'package:gotd/app/data/models/player_stats_model.dart';
import 'package:gotd/app/data/models/roadmap_detail_model.dart';
import 'package:gotd/app/data/models/roadmap_model.dart';
import 'package:gotd/app/data/services/firestore_paths.dart';
import 'package:gotd/app/features/journeys/domain/contracts/journey_creation_contracts.dart';
import 'package:gotd/app/features/missions/application/calculate_mission_completion_state.dart';
import 'package:gotd/app/features/missions/domain/contracts/mission_completion_contracts.dart';

class FirestoreService
    implements MissionCompletionGateway, JourneyPersistenceGateway {
  FirestoreService({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance,
        _paths = FirestorePaths(firestore ?? FirebaseFirestore.instance);

  final FirebaseFirestore _db;
  final FirestorePaths _paths;
  final Random _random = Random();

  bool _isDailyMissionContainer(String roadmapId) =>
      roadmapId == 'daily_missions_container';

  Stream<PlayerStatsModel?> streamPlayerStats(String userId) {
    if (userId.isEmpty) {
      return Stream.value(null);
    }

    return _paths
        .playerStatsRef(userId)
        .snapshots()
        .map((snapshot) => snapshot.exists ? PlayerStatsModel.fromFirestore(snapshot) : null);
  }

  Future<List<RoadmapModel>> getRoadmaps(String userId) async {
    final snapshot = await _paths
        .roadmapsRef(userId)
        .orderBy('createdAt', descending: false)
        .get();
    return snapshot.docs.map(RoadmapModel.fromFirestore).toList();
  }

  Future<RoadmapModel?> getRoadmap(String userId, String roadmapId) async {
    final doc = await _paths.roadmapRef(userId, roadmapId).get();
    return doc.exists ? RoadmapModel.fromFirestore(doc) : null;
  }

  @override
  Future<String> addRoadmap(String userId, String title, String category) async {
    final docRef = await _paths.roadmapsRef(userId).add({
      'tema': title,
      'descricao': category,
      'criadoPor': 'IA',
      'subtemas': <String>[],
      'createdAt': FieldValue.serverTimestamp(),
      'totalMissionsCount': 0,
      'completedMissionsCount': 0,
      'generationStatus': 'generating',
      'generationError': null,
    });
    return docRef.id;
  }

  @override
  Future<void> updateRoadmapGenerationState(
    String userId,
    String roadmapId, {
    required String status,
    String? errorMessage,
  }) async {
    await _paths.roadmapRef(userId, roadmapId).update({
      'generationStatus': status,
      'generationError': errorMessage,
    });
  }

  @override
  Future<void> saveRoadmapDetails(
    String userId,
    String roadmapId,
    RoadmapDetailModel details,
  ) async {
    await _paths.roadmapDetailsRef(userId, roadmapId).set(
      details.toFirestore(),
      SetOptions(merge: true),
    );
  }

  Future<RoadmapDetailModel?> getRoadmapDetails(
    String userId,
    String roadmapId,
  ) async {
    final doc = await _paths.roadmapDetailsRef(userId, roadmapId).get();
    return doc.exists ? RoadmapDetailModel.fromFirestore(doc) : null;
  }

  @override
  Future<String> addMissionToRoadmap(
    String userId,
    String roadmapId,
    MissionModel mission,
  ) async {
    final roadmapRef = _paths.roadmapRef(userId, roadmapId);
    final missionRef = await _paths.roadmapMissionsRef(userId, roadmapId).add(
      mission.toFirestore(),
    );

    await roadmapRef.update({
      'totalMissionsCount': FieldValue.increment(1),
    });

    await missionRef.update({'id': missionRef.id});
    return missionRef.id;
  }

  Future<List<MissionModel>> getRoadmapMissions(
    String userId,
    String roadmapId,
  ) async {
    final snapshot = await _paths
        .roadmapMissionsRef(userId, roadmapId)
        .orderBy('createdAt', descending: false)
        .get();
    return snapshot.docs.map(MissionModel.fromFirestore).toList();
  }

  Future<void> addDailyMission(String userId, MissionModel mission) async {
    final docRef = await _paths.dailyMissionsRef(userId).add(mission.toFirestore());
    await docRef.update({'id': docRef.id});
  }

  Future<List<MissionModel>> getDailyMissions(String userId) async {
    final snapshot = await _paths
        .dailyMissionsRef(userId)
        .orderBy('createdAt', descending: false)
        .get();
    return snapshot.docs.map(MissionModel.fromFirestore).toList();
  }

  Future<MissionModel?> getMission(
    String userId,
    String roadmapId,
    String missionId,
  ) async {
    final doc = _isDailyMissionContainer(roadmapId)
        ? await _paths.dailyMissionsRef(userId).doc(missionId).get()
        : await _paths.roadmapMissionsRef(userId, roadmapId).doc(missionId).get();

    return doc.exists ? MissionModel.fromFirestore(doc) : null;
  }

  Future<bool> isMissionCompleted(
    String userId,
    String roadmapId,
    String missionToCheckId,
  ) async {
    final roadmapMissionDoc = await _paths
        .roadmapMissionsRef(userId, roadmapId)
        .doc(missionToCheckId)
        .get();
    if (roadmapMissionDoc.exists) {
      return roadmapMissionDoc.data()?['concluida'] ?? false;
    }

    final dailyMissionDoc =
        await _paths.dailyMissionsRef(userId).doc(missionToCheckId).get();
    return dailyMissionDoc.exists &&
        (dailyMissionDoc.data()?['concluida'] ?? false);
  }

  Future<void> completeRoadmapMission(
    String userId,
    String roadmapId,
    String missionId,
  ) async {
    final roadmapRef = _paths.roadmapRef(userId, roadmapId);
    final missionRef = _paths.roadmapMissionsRef(userId, roadmapId).doc(missionId);

    final missionDoc = await missionRef.get();
    if (!missionDoc.exists) {
      throw Exception('Missão de roadmap não encontrada.');
    }

    if ((missionDoc.data()?['concluida'] ?? false) == true) {
      return;
    }

    final batch = _db.batch();
    batch.update(missionRef, {'concluida': true});
    batch.update(roadmapRef, {
      'completedMissionsCount': FieldValue.increment(1),
    });
    await batch.commit();
  }

  Future<void> completeDailyMission(String userId, String missionId) async {
    await _paths.dailyMissionsRef(userId).doc(missionId).update({'concluida': true});
  }

  @override
  Future<MissionCompletionResult> completeMissionAndApplyRewards(
    String userId,
    String roadmapId,
    MissionModel mission,
  ) async {
    final isDailyMission = _isDailyMissionContainer(roadmapId);
    final missionRef = isDailyMission
        ? _paths.dailyMissionsRef(userId).doc(mission.id)
        : _paths.roadmapMissionsRef(userId, roadmapId).doc(mission.id);
    final roadmapRef = isDailyMission ? null : _paths.roadmapRef(userId, roadmapId);
    final statsRef = _paths.playerStatsRef(userId);
    final rankingRef = _paths.rankingRef(userId);
    final inventoryItemRef = mission.itemRecompensa == null
        ? null
        : _paths.inventoryItemsRef(userId).doc();

    return _db.runTransaction((transaction) async {
      final missionSnapshot = await transaction.get(missionRef);
      if (!missionSnapshot.exists) {
        throw Exception('Missão não encontrada.');
      }

      final missionData = missionSnapshot.data() ?? {};
      if ((missionData['concluida'] ?? false) == true) {
        final statsSnapshot = await transaction.get(statsRef);
        final statsData = statsSnapshot.data() ?? {};
        return MissionCompletionResult(
          completed: false,
          newLevel: statsData['level'] ?? 1,
          leveledUp: false,
        );
      }

      final statsSnapshot = await transaction.get(statsRef);
      if (!statsSnapshot.exists) {
        throw Exception('Ficha do jogador não encontrada.');
      }

      final statsData = statsSnapshot.data() ?? {};
      final progression = calculateMissionCompletionState(
        statsData: statsData,
        mission: mission,
        pickAttributeIndex: (max) => _random.nextInt(max),
      );

      transaction.update(missionRef, {
        'concluida': true,
        'completedAt': FieldValue.serverTimestamp(),
      });

      if (roadmapRef != null) {
        transaction.update(roadmapRef, {
          'completedMissionsCount': FieldValue.increment(1),
        });
      }

      transaction.update(statsRef, {
        'atributos': progression.updatedAttributes,
        'level': progression.level,
        'currentXp': progression.currentXp,
        'xpToNextLevel': progression.xpToNextLevel,
        'totalXp': progression.totalXp,
        'lastUpdated': FieldValue.serverTimestamp(),
      });

      if (inventoryItemRef != null && mission.itemRecompensa != null) {
        final itemData = Map<String, dynamic>.from(mission.itemRecompensa!.toMap());
        itemData['id'] = inventoryItemRef.id;
        transaction.set(inventoryItemRef, itemData);
      }

      final displayName = statsData['displayName'] ?? 'Aventureiro Anônimo';
      transaction.set(
        rankingRef,
        {
          'displayName': displayName,
          'level': progression.level,
          'totalXp': progression.totalXp,
          'lastUpdated': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );

      return MissionCompletionResult(
        completed: true,
        newLevel: progression.level,
        leveledUp: progression.leveledUp,
        grantedItemId: inventoryItemRef?.id,
      );
    });
  }

  Future<void> addRecurrentTheme(String name) async {}

  Future<void> resetDailyMissions(String userId) async {
    final statsRef = _paths.playerStatsRef(userId);
    final dailyMissionsRef = _paths.dailyMissionsRef(userId);

    final statsDoc = await statsRef.get();
    if (!statsDoc.exists) {
      return;
    }

    final lastReset = statsDoc.data()?['dailyLastReset'] as Timestamp?;
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);

    if (lastReset == null || lastReset.toDate().isBefore(todayStart)) {
      final snapshot =
          await dailyMissionsRef.where('concluida', isEqualTo: true).get();

      if (snapshot.docs.isEmpty) {
        await statsRef.update({'dailyLastReset': Timestamp.now()});
        return;
      }

      final batch = _db.batch();
      for (final doc in snapshot.docs) {
        batch.update(doc.reference, {'concluida': false});
      }
      batch.update(statsRef, {'dailyLastReset': Timestamp.now()});
      await batch.commit();
    }
  }

  Future<void> forceResetDailyMissions(String userId) async {
    final statsRef = _paths.playerStatsRef(userId);
    final snapshot =
        await _paths.dailyMissionsRef(userId).where('concluida', isEqualTo: true).get();

    final batch = _db.batch();
    for (final doc in snapshot.docs) {
      batch.update(doc.reference, {'concluida': false});
    }
    batch.update(statsRef, {'dailyLastReset': Timestamp.now()});
    await batch.commit();
  }
}
