import 'package:google_generative_ai/google_generative_ai.dart';

class AiTextGenerationClient {
  AiTextGenerationClient({
    required String model,
    required String apiKey,
  }) : _model = GenerativeModel(
          model: model,
          apiKey: apiKey,
        );

  final GenerativeModel _model;

  Future<String> generateText(String prompt) async {
    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      final text = response.text;

      if (text == null || text.trim().isEmpty) {
        throw Exception('A resposta do provedor não contém texto.');
      }

      return text;
    } on GenerativeAIException catch (error) {
      throw Exception('Erro na API Gemini: ${error.message}');
    } catch (error) {
      throw Exception('Erro inesperado ao se comunicar com o Gemini: $error');
    }
  }
}
