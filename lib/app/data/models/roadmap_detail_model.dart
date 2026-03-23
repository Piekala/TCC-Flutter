// lib/app/data/models/roadmap_detail_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gotd/app/data/models/subtheme_model.dart'; // Importe o SubthemeModel

class RoadmapDetailModel {
  final String id;
  final List<SubthemeModel> subtemas;

  RoadmapDetailModel({
    required this.id,
    required this.subtemas,
  });

  factory RoadmapDetailModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return RoadmapDetailModel(
      id: doc.id,
      subtemas: (data['subtemas'] as List<dynamic>?)
              ?.map((s) => SubthemeModel.fromMap(s as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'subtemas': subtemas.map((s) => s.toMap()).toList(),
      'lastUpdated': FieldValue.serverTimestamp(),
    };
  }
}