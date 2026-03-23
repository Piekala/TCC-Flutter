Map<String, dynamic> validateGeneratedRoadmapSubtheme(
  Map<String, dynamic> payload, {
  required int fallbackOrder,
}) {
  final apendicesRaw = payload['apendices'];
  if (apendicesRaw is! List || apendicesRaw.isEmpty) {
    throw const FormatException(
      'Cada subtema precisa conter pelo menos um apêndice válido.',
    );
  }

  return {
    'id': _readRequiredString(payload, 'id'),
    'nome': _readRequiredString(payload, 'nome'),
    'descricao': _readRequiredString(payload, 'descricao'),
    'ordem': _readOptionalPositiveInt(payload['ordem']) ?? fallbackOrder,
    'apendices': apendicesRaw
        .map((appendix) => _validateGeneratedAppendix(appendix))
        .toList(),
  };
}

Map<String, dynamic> _validateGeneratedAppendix(Object? payload) {
  if (payload is! Map) {
    throw const FormatException('Apêndice inválido na estrutura do roadmap.');
  }

  final appendix = Map<String, dynamic>.from(payload);
  final missoesRaw = appendix['missoes'];

  return {
    'id': _readRequiredString(appendix, 'id'),
    'titulo': _readRequiredString(appendix, 'titulo'),
    'descricao': _readRequiredString(appendix, 'descricao'),
    'missoes': missoesRaw is List ? List<String>.from(missoesRaw) : <String>[],
  };
}

String _readRequiredString(Map<String, dynamic> source, String fieldName) {
  final value = source[fieldName];
  if (value is String && value.trim().isNotEmpty) {
    return value.trim();
  }
  throw FormatException('$fieldName é obrigatório e deve ser uma string.');
}

int? _readOptionalPositiveInt(Object? value) {
  if (value is int && value > 0) {
    return value;
  }
  return null;
}
