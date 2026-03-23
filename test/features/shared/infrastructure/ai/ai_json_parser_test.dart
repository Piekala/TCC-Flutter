import 'package:flutter_test/flutter_test.dart';
import 'package:gotd/app/features/shared/infrastructure/ai/ai_json_parser.dart';

void main() {
  group('AiJsonParser', () {
    const parser = AiJsonParser();

    test('extrai objeto JSON de resposta com markdown', () {
      const rawText = '''
```json
{"titulo":"Missao","xp":50}
```
''';

      expect(
        parser.parseObject(rawText),
        {'titulo': 'Missao', 'xp': 50},
      );
    });

    test('extrai lista JSON quando ha texto adicional', () {
      const rawText = '''
Aqui esta a resposta:
[
  {"nome":"Base"},
  {"nome":"Pratica"}
]
''';

      expect(
        parser.parseList(rawText),
        [
          {'nome': 'Base'},
          {'nome': 'Pratica'},
        ],
      );
    });

    test('falha quando nao encontra json', () {
      expect(
        () => parser.parse('sem payload estruturado'),
        throwsA(isA<FormatException>()),
      );
    });

    test('falha quando o tipo esperado nao bate', () {
      expect(
        () => parser.parseObject('[1,2,3]'),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
