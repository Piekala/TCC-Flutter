import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/features/player/application/filter_attribute_effects.dart';

void main() {
  group('filterAttributeEffects', () {
    test('mantem apenas atributos base com valores inteiros', () {
      final result = filterAttributeEffects({
        'Força': 2,
        'cura': 50,
        'carisma': 1,
        'descricao': 'bonus',
      });

      expect(result, {
        'Força': 2,
        'carisma': 1,
      });
    });
  });
}
