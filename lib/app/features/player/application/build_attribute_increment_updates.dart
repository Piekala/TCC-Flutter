import 'package:cloud_firestore/cloud_firestore.dart';

Map<String, dynamic> buildAttributeIncrementUpdates(
  Map<String, int> attributesToAdd, {
  String pathPrefix = 'atributos',
}) {
  final updates = <String, dynamic>{};
  for (final entry in attributesToAdd.entries) {
    updates['$pathPrefix.${entry.key}'] = FieldValue.increment(entry.value);
  }
  return updates;
}
