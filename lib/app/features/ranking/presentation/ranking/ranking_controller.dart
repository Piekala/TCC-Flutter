import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:gotd/app/data/models/player_stats_model.dart';
import 'package:gotd/app/features/shared/presentation/ui_feedback.dart';

class RankingController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  final isLoading = true.obs;
  final topPlayers = <PlayerStatsModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchRanking();
  }

  Future<void> fetchRanking() async {
    try {
      isLoading(true);
      final snapshot = await _db
          .collection('ranking')
          .orderBy('totalXp', descending: true)
          .limit(50)
          .get();

      final players = snapshot.docs
          .map((doc) => PlayerStatsModel.fromFirestore(doc))
          .toList();
      topPlayers.assignAll(players);
    } catch (error) {
      UiFeedback.error('Erro', 'Falha ao carregar o ranking: $error');
    } finally {
      isLoading(false);
    }
  }
}
