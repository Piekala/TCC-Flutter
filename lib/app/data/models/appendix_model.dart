class AppendixModel {
  AppendixModel({
    required this.id,
    required this.titulo,
    required this.descricao,
    List<String>? missoes,
  }) : missoes = missoes ?? <String>[];

  final String id;
  final String titulo;
  final String descricao;
  final List<String> missoes;

  factory AppendixModel.fromJson(Map<String, dynamic> json) {
    final rawMissions = json['missoes'] ?? json['missions'];
    return AppendixModel(
      id: json['id'] ?? '',
      titulo: json['titulo'] ?? json['nome'] ?? '',
      descricao: json['descricao'] ?? '',
      missoes: rawMissions is List
          ? List<String>.from(rawMissions)
          : (json['missionId'] != null ? <String>[json['missionId']] : <String>[]),
    );
  }

  factory AppendixModel.fromMap(Map<String, dynamic> map) {
    return AppendixModel.fromJson(map);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'descricao': descricao,
      'missoes': missoes,
    };
  }
}
