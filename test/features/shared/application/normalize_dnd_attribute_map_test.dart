import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/features/shared/application/normalize_dnd_attribute_map.dart';

void main() {
  group('normalizeDndAttributeMap', () {
    test('padroniza aliases para nomes canonicos', () {
      final normalized = normalizeDndAttributeMap({
        'forca': 2,
        'inteligencia': 1,
        'Sabedoria': 3,
      });

      expect(normalized, {
        'Força': 2,
        'Inteligência': 1,
        'Sabedoria': 3,
      });
    });

    test('ignora chaves invalidas e valores nao inteiros', () {
      final normalized = normalizeDndAttributeMap({
        'forca': 2,
        'foo': 10,
        'carisma': '3',
      });

      expect(normalized, {'Força': 2});
    });
  });
}
