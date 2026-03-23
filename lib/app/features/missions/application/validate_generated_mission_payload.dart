import 'package:gotd/app/features/shared/application/normalize_dnd_attribute_map.dart';

const _validDifficulties = {'Fácil', 'Médio', 'Difícil'};
const _validItemTypes = {'equipamento', 'consumivel', 'chave'};

Map<String, dynamic> validateGeneratedMissionPayload(
  Map<String, dynamic> payload, {
  required String generatedItemId,
  required bool forceNoRequirements,
}) {
  final titulo = _readRequiredString(payload, 'titulo');
  final descricaoReal = _readRequiredString(payload, 'descricaoReal');
  final descricaoFantasia = _readRequiredString(payload, 'descricaoFantasia');
  final xp = _readBoundedInt(payload['xp'], fieldName: 'xp', min: 0, max: 100);
  final dificuldade = _readAllowedString(
    payload['dificuldade'],
    fieldName: 'dificuldade',
    allowedValues: _validDifficulties,
  );
  final status = _readRequiredString(payload, 'status');
  final dialogos = _readStringList(
    payload['dialogos'],
    fieldName: 'dialogos',
    minItems: 1,
  );
  final atributosDnd = normalizeDndAttributeMap(
    _readMap(payload['atributosDND'], fieldName: 'atributosDND'),
  );

  if (atributosDnd.isEmpty) {
    throw const FormatException(
      'atributosDND deve conter pelo menos um atributo válido de D&D.',
    );
  }

  final narrativaPayload = _readMap(payload['narrativa'], fieldName: 'narrativa');
  final narrativa = <String, dynamic>{
    'titulo': _readRequiredString(narrativaPayload, 'titulo'),
    'descricao': _readRequiredString(narrativaPayload, 'descricao'),
    'dialogos': _readStringList(
      narrativaPayload['dialogos'],
      fieldName: 'narrativa.dialogos',
      minItems: 1,
    ),
  };

  final itemReward = _buildValidatedItemReward(
    payload['itemRecompensa'],
    generatedItemId: generatedItemId,
  );

  return {
    'id': payload['id']?.toString() ?? '',
    'titulo': titulo,
    'descricaoReal': descricaoReal,
    'descricaoFantasia': descricaoFantasia,
    'xp': xp,
    'dificuldade': dificuldade,
    'status': status,
    'dialogos': dialogos,
    'atributosDND': atributosDnd,
    'itemRecompensa': itemReward,
    'itemRequisito': forceNoRequirements
        ? null
        : _readNullableString(payload['itemRequisito']),
    'previousMissionId': forceNoRequirements
        ? null
        : _readNullableString(payload['previousMissionId']),
    'concluida': payload['concluida'] == true,
    'narrativa': narrativa,
  };
}

Map<String, dynamic>? _buildValidatedItemReward(
  Object? rawItemReward, {
  required String generatedItemId,
}) {
  if (rawItemReward == null) {
    return null;
  }

  final itemReward = _readMap(rawItemReward, fieldName: 'itemRecompensa');
  final tipo = _readAllowedString(
    itemReward['tipo'],
    fieldName: 'itemRecompensa.tipo',
    allowedValues: _validItemTypes,
  );
  final efeitos = normalizeItemEffects(
    _readMap(itemReward['efeitos'], fieldName: 'itemRecompensa.efeitos'),
  );

  if (efeitos.isEmpty) {
    throw const FormatException(
      'itemRecompensa.efeitos deve conter pelo menos um efeito válido.',
    );
  }

  return {
    'id': generatedItemId,
    'nome': _readRequiredString(itemReward, 'nome'),
    'descricao': _readRequiredString(itemReward, 'descricao'),
    'tipo': tipo,
    'efeitos': efeitos,
    'imageUrl': _readOptionalString(itemReward['imageUrl']) ??
        'https://via.placeholder.com/100',
    'slot': _readOptionalString(itemReward['slot']),
  };
}

Map<String, dynamic> _readMap(
  Object? value, {
  required String fieldName,
}) {
  if (value is Map<String, dynamic>) {
    return value;
  }
  if (value is Map) {
    return Map<String, dynamic>.from(value);
  }
  throw FormatException('$fieldName deve ser um objeto JSON válido.');
}

String _readRequiredString(Map<String, dynamic> source, String fieldName) {
  final value = source[fieldName];
  if (value is String && value.trim().isNotEmpty) {
    return value.trim();
  }
  throw FormatException('$fieldName é obrigatório e deve ser uma string.');
}

String _readAllowedString(
  Object? value, {
  required String fieldName,
  required Set<String> allowedValues,
}) {
  if (value is String && allowedValues.contains(value.trim())) {
    return value.trim();
  }
  throw FormatException(
    '$fieldName deve ser um dos valores: ${allowedValues.join(', ')}.',
  );
}

String? _readNullableString(Object? value) {
  if (value == null) {
    return null;
  }
  if (value is String && value.trim().isNotEmpty) {
    return value.trim();
  }
  return null;
}

String? _readOptionalString(Object? value) {
  if (value is String && value.trim().isNotEmpty) {
    return value.trim();
  }
  return null;
}

int _readBoundedInt(
  Object? value, {
  required String fieldName,
  required int min,
  required int max,
}) {
  if (value is int && value >= min && value <= max) {
    return value;
  }
  throw FormatException('$fieldName deve ser um inteiro entre $min e $max.');
}

List<String> _readStringList(
  Object? value, {
  required String fieldName,
  required int minItems,
}) {
  if (value is! List) {
    throw FormatException('$fieldName deve ser uma lista de strings.');
  }

  final items = value
      .whereType<String>()
      .map((item) => item.trim())
      .where((item) => item.isNotEmpty)
      .toList();
  if (items.length < minItems) {
    throw FormatException(
      '$fieldName deve conter pelo menos $minItems item(ns) válido(s).',
    );
  }
  return items;
}
