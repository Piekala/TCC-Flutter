import 'package:gotd/app/features/shared/application/normalize_dnd_attribute_map.dart';

Map<String, int> filterAttributeEffects(Map<String, dynamic> effects) {
  return normalizeDndAttributeMap(effects);
}
