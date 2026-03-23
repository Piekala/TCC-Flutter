import 'dart:convert';

/// Extrai e decodifica o primeiro bloco JSON válido de uma resposta de texto.
///
/// O Gemini às vezes devolve texto extra, fences Markdown ou explicações
/// antes/depois do JSON. Este parser isola o payload para manter a camada de
/// infraestrutura previsível e fácil de testar.
class AiJsonParser {
  const AiJsonParser();

  String extractJsonString(String rawText) {
    if (rawText.trim().isEmpty) {
      throw const FormatException('A resposta da IA não contém texto.');
    }

    final cleanedText = rawText
        .replaceAll('```json', '')
        .replaceAll('```', '')
        .trim();

    var startIndex = cleanedText.indexOf('{');
    final listStartIndex = cleanedText.indexOf('[');

    if (startIndex == -1 || (listStartIndex != -1 && listStartIndex < startIndex)) {
      startIndex = listStartIndex;
    }

    if (startIndex == -1) {
      throw const FormatException('A resposta da IA não continha JSON válido.');
    }

    final isObject = cleanedText[startIndex] == '{';
    final endIndex =
        isObject ? cleanedText.lastIndexOf('}') : cleanedText.lastIndexOf(']');

    if (endIndex == -1 || endIndex < startIndex) {
      throw const FormatException('JSON malformado na resposta da IA.');
    }

    return cleanedText.substring(startIndex, endIndex + 1);
  }

  dynamic parse(String rawText) {
    final jsonString = extractJsonString(rawText);
    return jsonDecode(jsonString);
  }

  Map<String, dynamic> parseObject(String rawText) {
    final decoded = parse(rawText);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Era esperado um objeto JSON.');
    }
    return decoded;
  }

  List<dynamic> parseList(String rawText) {
    final decoded = parse(rawText);
    if (decoded is! List<dynamic>) {
      throw const FormatException('Era esperado um array JSON.');
    }
    return decoded;
  }
}
