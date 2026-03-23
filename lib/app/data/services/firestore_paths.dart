import 'package:cloud_firestore/cloud_firestore.dart';

class FirestorePaths {
  FirestorePaths(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> users() => _db.collection('users');

  DocumentReference<Map<String, dynamic>> userRef(String userId) =>
      users().doc(userId);

  CollectionReference<Map<String, dynamic>> roadmapsRef(String userId) =>
      userRef(userId).collection('roadmaps');

  DocumentReference<Map<String, dynamic>> roadmapRef(
    String userId,
    String roadmapId,
  ) =>
      roadmapsRef(userId).doc(roadmapId);

  CollectionReference<Map<String, dynamic>> roadmapMissionsRef(
    String userId,
    String roadmapId,
  ) =>
      roadmapRef(userId, roadmapId).collection('missions');

  CollectionReference<Map<String, dynamic>> dailyMissionsRef(String userId) =>
      userRef(userId).collection('dailyMissions');

  DocumentReference<Map<String, dynamic>> playerStatsRef(String userId) =>
      userRef(userId).collection('playerData').doc('stats');

  CollectionReference<Map<String, dynamic>> inventoryItemsRef(String userId) =>
      userRef(userId)
          .collection('playerData')
          .doc('inventory')
          .collection('items');

  DocumentReference<Map<String, dynamic>> roadmapDetailsRef(
    String userId,
    String roadmapId,
  ) =>
      roadmapRef(userId, roadmapId).collection('details').doc('data');

  DocumentReference<Map<String, dynamic>> rankingRef(String userId) =>
      _db.collection('ranking').doc(userId);
}
