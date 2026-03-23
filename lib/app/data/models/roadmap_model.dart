import 'package:cloud_firestore/cloud_firestore.dart';

class RoadmapModel {
  const RoadmapModel({
    required this.id,
    required this.tema,
    required this.descricao,
    required this.criadoPor,
    required this.subtemas,
    required this.totalMissionsCount,
    required this.completedMissionsCount,
    this.generationStatus = 'ready',
    this.generationError,
  });

  final String id;
  final String tema;
  final String descricao;
  final String criadoPor;
  final List<String> subtemas;
  final int totalMissionsCount;
  final int completedMissionsCount;
  final String generationStatus;
  final String? generationError;

  factory RoadmapModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return RoadmapModel(
      id: doc.id,
      tema: data['tema'] ?? data['title'] ?? 'Jornada sem título',
      descricao: data['descricao'] ?? data['category'] ?? 'Geral',
      criadoPor: data['criadoPor'] ?? 'IA',
      subtemas: List<String>.from(data['subtemas'] ?? <String>[]),
      totalMissionsCount: data['totalMissionsCount'] ?? 0,
      completedMissionsCount: data['completedMissionsCount'] ?? 0,
      generationStatus: data['generationStatus'] ?? 'ready',
      generationError: data['generationError'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'tema': tema,
      'descricao': descricao,
      'criadoPor': criadoPor,
      'subtemas': subtemas,
      'totalMissionsCount': totalMissionsCount,
      'completedMissionsCount': completedMissionsCount,
      'generationStatus': generationStatus,
      'generationError': generationError,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
