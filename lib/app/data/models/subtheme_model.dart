import 'package:gotd/app/data/models/appendix_model.dart';

class SubthemeModel {
  const SubthemeModel({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.ordem,
    required this.apendices,
  });

  final String id;
  final String nome;
  final String descricao;
  final int ordem;
  final List<AppendixModel> apendices;

  factory SubthemeModel.fromJson(Map<String, dynamic> json) {
    final rawAppendices = json['apendices'];
    return SubthemeModel(
      id: json['id'] ?? '',
      nome: json['nome'] ?? '',
      descricao: json['descricao'] ?? '',
      ordem: json['ordem'] ?? 0,
      apendices: (rawAppendices as List<dynamic>?)
              ?.map((item) {
                if (item is String) {
                  return AppendixModel(
                    id: item,
                    titulo: '',
                    descricao: '',
                  );
                }
                return AppendixModel.fromJson(item as Map<String, dynamic>);
              })
              .toList() ??
          <AppendixModel>[],
    );
  }

  factory SubthemeModel.fromMap(Map<String, dynamic> map) {
    return SubthemeModel.fromJson(map);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'ordem': ordem,
      'apendices': apendices.map((item) => item.toMap()).toList(),
    };
  }
}
